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
} from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import AsyncStorage from '@react-native-async-storage/async-storage';
import API, { resolveImageUrl } from '../services/api';
import { colors } from '../theme';

const NOTIF_SETTINGS_KEY = 'notificationSettings';

export default function AccountSettingsScreen({ navigation }) {
  const [nama, setNama] = useState('Pengguna');
  const [email, setEmail] = useState('');
  const [userPhoto, setUserPhoto] = useState(null);
  const [avatarError, setAvatarError] = useState(false);

  // Toggle Switch State
  const [komentarNotif, setKomentarNotif] = useState(true);
  const [ratingNotif, setRatingNotif] = useState(false);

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
          <TouchableOpacity
            style={styles.menuRow}
            onPress={() => Alert.alert('Kelola Email', 'Fitur pengubahan email akan dikirim via verifikasi email.')}
          >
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

          <TouchableOpacity
            style={styles.menuRow}
            onPress={() => Alert.alert('Ubah Password', 'Link riset password telah dikirim ke email kamu.')}
          >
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
});