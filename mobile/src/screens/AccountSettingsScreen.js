import React, { useState, useEffect, useCallback } from 'react';
import {
  StyleSheet,
  Text,
  View,
  TouchableOpacity,
  ScrollView,
  StatusBar,
  SafeAreaView,
  Platform,
  Switch,
  Alert,
  Image,
  Modal,
  TextInput,
  ActivityIndicator,
} from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import AsyncStorage from '@react-native-async-storage/async-storage';
import API, { resolveImageUrl } from '../services/api';
import { colors } from '../theme';

const NOTIF_SETTINGS_KEY = 'notificationSettings';
const PASSWORD_REGEX = /^[A-Za-z0-9]{8,}$/;

export default function AccountSettingsScreen({ navigation }) {
  const [nama, setNama] = useState('Pengguna');
  const [email, setEmail] = useState('');
  const [userPhoto, setUserPhoto] = useState(null);
  const [avatarError, setAvatarError] = useState(false);

  // Toggle Switch State
  const [komentarNotif, setKomentarNotif] = useState(true);
  const [ratingNotif, setRatingNotif] = useState(false);

  // Modal Kelola Email
  const [showEmailModal, setShowEmailModal] = useState(false);
  const [newEmail, setNewEmail] = useState('');
  const [emailConfirmPassword, setEmailConfirmPassword] = useState('');
  const [showEmailPassword, setShowEmailPassword] = useState(false);
  const [savingEmail, setSavingEmail] = useState(false);

  // Modal Ubah Password
  const [showPasswordModal, setShowPasswordModal] = useState(false);
  const [currentPassword, setCurrentPassword] = useState('');
  const [newPassword, setNewPassword] = useState('');
  const [confirmNewPassword, setConfirmNewPassword] = useState('');
  const [showCurrentPassword, setShowCurrentPassword] = useState(false);
  const [showNewPassword, setShowNewPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);
  const [savingPassword, setSavingPassword] = useState(false);

  const loadUserData = useCallback(async () => {
    try {
      const storedUser = await AsyncStorage.getItem('userData');
      if (!storedUser) return;

      const user = JSON.parse(storedUser);
      if (user.nama || user.name) setNama(user.nama || user.name);
      if (user.email) setEmail(user.email);
      setUserPhoto(user.foto || user.avatar || null);

      const userId =
        user.id_user ??
        user.id ??
        user.user?.id_user ??
        user.user?.id ??
        null;

      if (userId) {
        const res = await API.get(`/auth/user/profile/${userId}`).catch(() => null);
        if (res?.data?.user) {
          const syncedUser = { ...user, ...res.data.user };
          if (syncedUser.nama) setNama(syncedUser.nama);
          if (syncedUser.email) setEmail(syncedUser.email);
          setUserPhoto(syncedUser.foto || null);
          await AsyncStorage.setItem('userData', JSON.stringify(syncedUser));
        }
      }
    } catch (error) {
      console.error('Gagal memuat data akun:', error.message);
    }
  }, []);

  const loadNotificationSettings = useCallback(async () => {
    try {
      const saved = await AsyncStorage.getItem(NOTIF_SETTINGS_KEY);
      if (saved) {
        const parsed = JSON.parse(saved);
        if (typeof parsed.komentar === 'boolean') setKomentarNotif(parsed.komentar);
        if (typeof parsed.rating === 'boolean') setRatingNotif(parsed.rating);
      }
    } catch (error) {
      console.error('Gagal memuat pengaturan notifikasi:', error.message);
    }
  }, []);

  useEffect(() => {
    loadUserData();
    loadNotificationSettings();
  }, [loadUserData, loadNotificationSettings]);

  useEffect(() => {
    const unsubscribe = navigation.addListener('focus', () => {
      loadUserData();
      loadNotificationSettings();
    });
    return unsubscribe;
  }, [navigation, loadUserData, loadNotificationSettings]);

  const handleToggleKomentar = async (value) => {
    setKomentarNotif(value);
    try {
      await AsyncStorage.setItem(
        NOTIF_SETTINGS_KEY,
        JSON.stringify({ komentar: value, rating: ratingNotif })
      );
    } catch (error) {
      console.error('Gagal menyimpan pengaturan komentar:', error.message);
    }
  };

  const handleToggleRating = async (value) => {
    setRatingNotif(value);
    try {
      await AsyncStorage.setItem(
        NOTIF_SETTINGS_KEY,
        JSON.stringify({ komentar: komentarNotif, rating: value })
      );
    } catch (error) {
      console.error('Gagal menyimpan pengaturan rating:', error.message);
    }
  };

  const openEmailModal = () => {
    setNewEmail(email);
    setEmailConfirmPassword('');
    setShowEmailPassword(false);
    setShowEmailModal(true);
  };

  const handleUpdateEmail = async () => {
    const cleanEmail = newEmail.trim().toLowerCase();

    if (!cleanEmail || !cleanEmail.includes('@')) {
      Alert.alert('Perhatian', 'Masukkan alamat email baru yang valid.');
      return;
    }

    if (cleanEmail === email.trim().toLowerCase()) {
      Alert.alert('Perhatian', 'Email baru sama dengan email yang sedang dipakai.');
      return;
    }

    if (!emailConfirmPassword.trim()) {
      Alert.alert('Perhatian', 'Masukkan password saat ini untuk konfirmasi.');
      return;
    }

    try {
      setSavingEmail(true);
      const res = await API.put('/auth/user/email', {
        email: cleanEmail,
        password: emailConfirmPassword,
      });

      const updatedEmail = res.data?.user?.email || cleanEmail;
      setEmail(updatedEmail);

      const storedUser = await AsyncStorage.getItem('userData');
      if (storedUser) {
        const parsedUser = JSON.parse(storedUser);
        await AsyncStorage.setItem(
          'userData',
          JSON.stringify({ ...parsedUser, email: updatedEmail })
        );
      }

      setShowEmailModal(false);
      setEmailConfirmPassword('');
      Alert.alert('Berhasil', res.data?.message || 'Email akun berhasil diperbarui.');
    } catch (error) {
      Alert.alert(
        'Gagal Mengubah Email',
        error.response?.data?.message || 'Tidak dapat memperbarui email.'
      );
    } finally {
      setSavingEmail(false);
    }
  };

  const openPasswordModal = () => {
    setCurrentPassword('');
    setNewPassword('');
    setConfirmNewPassword('');
    setShowCurrentPassword(false);
    setShowNewPassword(false);
    setShowConfirmPassword(false);
    setShowPasswordModal(true);
  };

  const handleUpdatePassword = async () => {
    if (!currentPassword.trim()) {
      Alert.alert('Perhatian', 'Password lama wajib diisi.');
      return;
    }

    if (!PASSWORD_REGEX.test(newPassword)) {
      Alert.alert(
        'Perhatian',
        'Password baru harus minimal 8 karakter berupa huruf atau angka.'
      );
      return;
    }

    if (newPassword !== confirmNewPassword) {
      Alert.alert('Perhatian', 'Konfirmasi password baru tidak cocok.');
      return;
    }

    try {
      setSavingPassword(true);
      const res = await API.put('/auth/password', {
        currentPassword,
        newPassword,
      });

      setShowPasswordModal(false);
      setCurrentPassword('');
      setNewPassword('');
      setConfirmNewPassword('');
      Alert.alert('Berhasil', res.data?.message || 'Password berhasil diperbarui.');
    } catch (error) {
      Alert.alert(
        'Gagal Mengubah Password',
        error.response?.data?.message || 'Tidak dapat mengubah password.'
      );
    } finally {
      setSavingPassword(false);
    }
  };

  const initialLetter = nama ? nama.trim().charAt(0).toUpperCase() : 'U';
  const resolvedUserPhoto = resolveImageUrl(userPhoto);

  useEffect(() => {
    setAvatarError(false);
  }, [resolvedUserPhoto]);

  return (
    <SafeAreaView style={styles.container}>
      <StatusBar barStyle="dark-content" backgroundColor={colors.background} />

      {/* Header */}
      <View style={styles.header}>
        <TouchableOpacity style={styles.backBtn} onPress={() => navigation.goBack()}>
          <Ionicons name="arrow-back" size={20} color={colors.text} />
        </TouchableOpacity>
        <Text style={styles.headerTitle}>Pengaturan Akun</Text>
        <View style={{ width: 36 }} />
      </View>

      <ScrollView contentContainerStyle={styles.scrollContent} showsVerticalScrollIndicator={false}>
        {/* User Brief Card */}
        <View style={styles.userCard}>
          <View style={styles.avatarMini}>
            {resolvedUserPhoto && !avatarError ? (
              <Image
                source={{ uri: resolvedUserPhoto }}
                style={styles.fullImage}
                onError={() => setAvatarError(true)}
              />
            ) : (
              <Text style={styles.avatarText}>{initialLetter}</Text>
            )}
          </View>
          <View style={{ flex: 1 }}>
            <Text style={styles.userName}>{nama}</Text>
            <Text style={styles.userEmail}>{email}</Text>
          </View>
        </View>

        {/* AKUN & KEAMANAN SECTION */}
        <Text style={styles.sectionHeader}>AKUN & KEAMANAN</Text>
        <View style={styles.cardGroup}>
          <TouchableOpacity style={styles.menuRow} onPress={openEmailModal}>
            <View style={styles.iconBox}>
              <Ionicons name="mail-outline" size={18} color={colors.surface} />
            </View>
            <View style={{ flex: 1 }}>
              <Text style={styles.menuTitle}>Kelola email</Text>
              <Text style={styles.menuSubtitle}>{email}</Text>
            </View>
            <Ionicons name="chevron-forward" size={18} color={colors.textMuted} />
          </TouchableOpacity>

          <View style={styles.divider} />

          <TouchableOpacity style={styles.menuRow} onPress={openPasswordModal}>
            <View style={styles.iconBox}>
              <Ionicons name="lock-closed-outline" size={18} color={colors.surface} />
            </View>
            <View style={{ flex: 1 }}>
              <Text style={styles.menuTitle}>Ubah password</Text>
              <Text style={styles.menuSubtitle}>Jaga keamanan akunmu</Text>
            </View>
            <Ionicons name="chevron-forward" size={18} color={colors.textMuted} />
          </TouchableOpacity>
        </View>

        {/* NOTIFIKASI SECTION */}
        <Text style={styles.sectionHeader}>NOTIFIKASI</Text>
        <View style={styles.cardGroup}>
          <View style={styles.switchRow}>
            <View style={styles.iconBox}>
              <Ionicons name="chatbubble-outline" size={18} color={colors.surface} />
            </View>
            <View style={{ flex: 1 }}>
              <Text style={styles.menuTitle}>Komentar</Text>
              <Text style={styles.menuSubtitle}>
                {komentarNotif ? 'Aktif - komentar baru di resepmu' : 'Nonaktif'}
              </Text>
            </View>
            <Switch
              value={komentarNotif}
              onValueChange={handleToggleKomentar}
              trackColor={{ false: colors.border, true: colors.primary }}
              thumbColor={komentarNotif ? colors.surface : colors.textMuted}
            />
          </View>

          <View style={styles.divider} />

          <View style={styles.switchRow}>
            <View style={styles.iconBox}>
              <Ionicons name="star-outline" size={18} color={colors.surface} />
            </View>
            <View style={{ flex: 1 }}>
              <Text style={styles.menuTitle}>Rating</Text>
              <Text style={styles.menuSubtitle}>
                {ratingNotif ? 'Aktif - penilaian baru di resepmu' : 'Nonaktif - penilaian baru di resepmu'}
              </Text>
            </View>
            <Switch
              value={ratingNotif}
              onValueChange={handleToggleRating}
              trackColor={{ false: colors.border, true: colors.primary }}
              thumbColor={ratingNotif ? colors.surface : colors.textMuted}
            />
          </View>
        </View>

        {/* Bottom Link */}
        <TouchableOpacity style={styles.backLinkBtn} onPress={() => navigation.goBack()}>
          <Ionicons name="arrow-back" size={16} color={colors.primary} style={{ marginRight: 6 }} />
          <Text style={styles.backLinkText}>Kembali ke Profil</Text>
        </TouchableOpacity>
      </ScrollView>

      {/* Modal Kelola Email */}
      <Modal
        visible={showEmailModal}
        transparent
        animationType="fade"
        onRequestClose={() => !savingEmail && setShowEmailModal(false)}
      >
        <View style={styles.modalBackdrop}>
          <View style={styles.modalCard}>
            <Text style={styles.modalTitle}>Kelola Email</Text>
            <Text style={styles.modalSubtitle}>
              Masukkan email baru dan password akunmu saat ini.
            </Text>

            <Text style={styles.inputLabel}>Email Baru</Text>
            <TextInput
              style={styles.modalInput}
              value={newEmail}
              onChangeText={setNewEmail}
              placeholder="nama@email.com"
              placeholderTextColor={colors.textMuted}
              keyboardType="email-address"
              autoCapitalize="none"
              autoCorrect={false}
            />

            <Text style={styles.inputLabel}>Password Saat Ini</Text>
            <View style={styles.passwordInputRow}>
              <TextInput
                style={styles.passwordInputField}
                value={emailConfirmPassword}
                onChangeText={setEmailConfirmPassword}
                placeholder="Masukkan password"
                placeholderTextColor={colors.textMuted}
                secureTextEntry={!showEmailPassword}
              />
              <TouchableOpacity
                onPress={() => setShowEmailPassword((prev) => !prev)}
                hitSlop={{ top: 8, bottom: 8, left: 8, right: 8 }}
              >
                <Ionicons
                  name={showEmailPassword ? 'eye-off-outline' : 'eye-outline'}
                  size={18}
                  color={colors.textMuted}
                />
              </TouchableOpacity>
            </View>

            <View style={styles.modalBtnRow}>
              <TouchableOpacity
                style={styles.cancelBtn}
                disabled={savingEmail}
                onPress={() => setShowEmailModal(false)}
              >
                <Text style={styles.cancelBtnText}>Batal</Text>
              </TouchableOpacity>

              <TouchableOpacity
                style={[styles.saveBtn, savingEmail && styles.btnDisabled]}
                disabled={savingEmail}
                onPress={handleUpdateEmail}
              >
                {savingEmail ? (
                  <ActivityIndicator size="small" color={colors.surface} />
                ) : (
                  <Text style={styles.saveBtnText}>Simpan</Text>
                )}
              </TouchableOpacity>
            </View>
          </View>
        </View>
      </Modal>

      {/* Modal Ubah Password */}
      <Modal
        visible={showPasswordModal}
        transparent
        animationType="fade"
        onRequestClose={() => !savingPassword && setShowPasswordModal(false)}
      >
        <View style={styles.modalBackdrop}>
          <View style={styles.modalCard}>
            <Text style={styles.modalTitle}>Ubah Password</Text>
            <Text style={styles.modalSubtitle}>
              Minimal 8 karakter huruf atau angka.
            </Text>

            <Text style={styles.inputLabel}>Password Lama</Text>
            <View style={styles.passwordInputRow}>
              <TextInput
                style={styles.passwordInputField}
                value={currentPassword}
                onChangeText={setCurrentPassword}
                placeholder="Password lama"
                placeholderTextColor={colors.textMuted}
                secureTextEntry={!showCurrentPassword}
              />
              <TouchableOpacity
                onPress={() => setShowCurrentPassword((prev) => !prev)}
                hitSlop={{ top: 8, bottom: 8, left: 8, right: 8 }}
              >
                <Ionicons
                  name={showCurrentPassword ? 'eye-off-outline' : 'eye-outline'}
                  size={18}
                  color={colors.textMuted}
                />
              </TouchableOpacity>
            </View>

            <Text style={styles.inputLabel}>Password Baru</Text>
            <View style={styles.passwordInputRow}>
              <TextInput
                style={styles.passwordInputField}
                value={newPassword}
                onChangeText={setNewPassword}
                placeholder="Password baru"
                placeholderTextColor={colors.textMuted}
                secureTextEntry={!showNewPassword}
              />
              <TouchableOpacity
                onPress={() => setShowNewPassword((prev) => !prev)}
                hitSlop={{ top: 8, bottom: 8, left: 8, right: 8 }}
              >
                <Ionicons
                  name={showNewPassword ? 'eye-off-outline' : 'eye-outline'}
                  size={18}
                  color={colors.textMuted}
                />
              </TouchableOpacity>
            </View>

            <Text style={styles.inputLabel}>Konfirmasi Password Baru</Text>
            <View style={styles.passwordInputRow}>
              <TextInput
                style={styles.passwordInputField}
                value={confirmNewPassword}
                onChangeText={setConfirmNewPassword}
                placeholder="Ulangi password baru"
                placeholderTextColor={colors.textMuted}
                secureTextEntry={!showConfirmPassword}
              />
              <TouchableOpacity
                onPress={() => setShowConfirmPassword((prev) => !prev)}
                hitSlop={{ top: 8, bottom: 8, left: 8, right: 8 }}
              >
                <Ionicons
                  name={showConfirmPassword ? 'eye-off-outline' : 'eye-outline'}
                  size={18}
                  color={colors.textMuted}
                />
              </TouchableOpacity>
            </View>

            <View style={styles.modalBtnRow}>
              <TouchableOpacity
                style={styles.cancelBtn}
                disabled={savingPassword}
                onPress={() => setShowPasswordModal(false)}
              >
                <Text style={styles.cancelBtnText}>Batal</Text>
              </TouchableOpacity>

              <TouchableOpacity
                style={[styles.saveBtn, savingPassword && styles.btnDisabled]}
                disabled={savingPassword}
                onPress={handleUpdatePassword}
              >
                {savingPassword ? (
                  <ActivityIndicator size="small" color={colors.surface} />
                ) : (
                  <Text style={styles.saveBtnText}>Simpan</Text>
                )}
              </TouchableOpacity>
            </View>
          </View>
        </View>
      </Modal>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.background,
    paddingTop: Platform.OS === 'android' ? StatusBar.currentHeight + 12 : 12,
  },
  header: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 20,
    paddingBottom: 14,
  },
  backBtn: {
    width: 36,
    height: 36,
    borderRadius: 18,
    backgroundColor: colors.surface,
    alignItems: 'center',
    justifyContent: 'center',
  },
  headerTitle: {
    color: colors.text,
    fontSize: 16,
    fontWeight: 'bold',
  },
  scrollContent: {
    paddingHorizontal: 20,
    paddingBottom: 40,
  },
  userCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.surface,
    borderRadius: 18,
    padding: 16,
    marginVertical: 14,
  },
  avatarMini: {
    width: 46,
    height: 46,
    borderRadius: 23,
    backgroundColor: colors.primary,
    alignItems: 'center',
    justifyContent: 'center',
    marginRight: 14,
    overflow: 'hidden',
  },
  fullImage: {
    width: '100%',
    height: '100%',
  },
  avatarText: {
    color: colors.surface,
    fontWeight: 'bold',
    fontSize: 18,
  },
  userName: {
    color: colors.text,
    fontSize: 15,
    fontWeight: 'bold',
  },
  userEmail: {
    color: colors.textSecondary,
    fontSize: 12,
    marginTop: 2,
  },
  sectionHeader: {
    color: colors.secondary,
    fontSize: 11,
    fontWeight: 'bold',
    marginBottom: 8,
    marginTop: 12,
    letterSpacing: 0.5,
  },
  cardGroup: {
    backgroundColor: colors.surface,
    borderRadius: 16,
    paddingHorizontal: 14,
    marginBottom: 16,
  },
  menuRow: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingVertical: 14,
  },
  switchRow: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingVertical: 12,
  },
  iconBox: {
    width: 32,
    height: 32,
    borderRadius: 10,
    backgroundColor: colors.secondary,
    alignItems: 'center',
    justifyContent: 'center',
    marginRight: 12,
  },
  menuTitle: {
    color: colors.text,
    fontSize: 13,
    fontWeight: 'bold',
  },
  menuSubtitle: {
    color: colors.textSecondary,
    fontSize: 11,
    marginTop: 2,
  },
  divider: {
    height: 1,
    backgroundColor: colors.surfaceAlt,
  },
  backLinkBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 10,
  },
  backLinkText: {
    color: colors.primary,
    fontSize: 13,
    fontWeight: 'bold',
  },
  modalBackdrop: {
    flex: 1,
    backgroundColor: 'rgba(0,0,0,0.45)',
    justifyContent: 'center',
    alignItems: 'center',
    paddingHorizontal: 22,
  },
  modalCard: {
    width: '100%',
    backgroundColor: colors.surface,
    borderRadius: 20,
    padding: 20,
  },
  modalTitle: {
    color: colors.text,
    fontSize: 16,
    fontWeight: 'bold',
    marginBottom: 4,
  },
  modalSubtitle: {
    color: colors.textSecondary,
    fontSize: 12,
    marginBottom: 14,
  },
  inputLabel: {
    color: colors.text,
    fontSize: 12,
    fontWeight: '600',
    marginBottom: 6,
  },
  modalInput: {
    backgroundColor: colors.background,
    borderWidth: 1,
    borderColor: colors.border,
    borderRadius: 14,
    paddingHorizontal: 14,
    paddingVertical: 10,
    color: colors.text,
    fontSize: 13,
    marginBottom: 12,
  },
  passwordInputRow: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.background,
    borderWidth: 1,
    borderColor: colors.border,
    borderRadius: 14,
    paddingHorizontal: 14,
    paddingVertical: 10,
    marginBottom: 12,
  },
  passwordInputField: {
    flex: 1,
    color: colors.text,
    fontSize: 13,
    paddingVertical: 0,
    marginRight: 8,
  },
  modalBtnRow: {
    flexDirection: 'row',
    justifyContent: 'flex-end',
    marginTop: 6,
    gap: 10,
  },
  cancelBtn: {
    paddingVertical: 10,
    paddingHorizontal: 16,
    borderRadius: 16,
    borderWidth: 1,
    borderColor: colors.border,
  },
  cancelBtnText: {
    color: colors.textSecondary,
    fontSize: 13,
    fontWeight: '600',
  },
  saveBtn: {
    backgroundColor: colors.primary,
    paddingVertical: 10,
    paddingHorizontal: 20,
    borderRadius: 16,
    minWidth: 84,
    alignItems: 'center',
  },
  saveBtnText: {
    color: colors.surface,
    fontSize: 13,
    fontWeight: 'bold',
  },
  btnDisabled: {
    opacity: 0.7,
  },
});