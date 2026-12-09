import React from 'react';
import { View, StyleSheet, TouchableOpacity } from 'react-native';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';

import HomeScreen from '../screens/HomeScreen';
import SearchScreen from '../screens/SearchScreen';
import FavoriteRecipesScreen from '../screens/FavoriteRecipesScreen';
import ProfileScreen from '../screens/ProfileScreen';
import { colors } from '../theme';

// Komponen kosong yang valid untuk slot tombol tengah di Bottom Bar
const EmptyTabScreen = () => <View />;

const Tab = createBottomTabNavigator();

export default function MainTabNavigator() {
  const insets = useSafeAreaInsets();
  const bottomInset = Math.max(insets.bottom, 10);

  return (
    <Tab.Navigator
      screenOptions={({ route }) => ({
        headerShown: false,
        tabBarStyle: {
          backgroundColor: colors.surface,
          borderTopWidth: 1,
          borderTopColor: colors.border,
          height: 58 + bottomInset,
          paddingBottom: bottomInset,
          paddingTop: 6,
        },
        tabBarActiveTintColor: colors.primary,
        tabBarInactiveTintColor: colors.textMuted,
        tabBarIcon: ({ color, size, focused }) => {
          let iconName;
          if (route.name === 'Beranda') iconName = focused ? 'home' : 'home-outline';
          else if (route.name === 'Cari') iconName = focused ? 'search' : 'search-outline';
          else if (route.name === 'Favorit') iconName = focused ? 'heart' : 'heart-outline';
          else if (route.name === 'Profil') iconName = focused ? 'person' : 'person-outline';

          return <Ionicons name={iconName} size={size} color={color} />;
        },
      })}
    >
      <Tab.Screen name="Beranda" component={HomeScreen} />
      <Tab.Screen name="Cari" component={SearchScreen} />

      {/* Tombol Melayang Tambah Resep (Tengah) */}
      <Tab.Screen
        name="Tambah"
        component={EmptyTabScreen}
        options={({ navigation }) => ({
          tabBarButton: () => (
            <TouchableOpacity
              style={[
                styles.addBtnContainer,
                { top: -10 - Math.round(bottomInset * 0.25) },
              ]}
              activeOpacity={0.8}
              onPress={() => navigation.navigate('AddRecipe')}
            >
              <View style={styles.addBtn}>
                <Ionicons name="add" size={28} color={colors.surface} />
              </View>
            </TouchableOpacity>
          ),
        })}
      />

      <Tab.Screen name="Favorit" component={FavoriteRecipesScreen} />
      <Tab.Screen name="Profil" component={ProfileScreen} />
    </Tab.Navigator>
  );
}

const styles = StyleSheet.create({
  addBtnContainer: {
    justifyContent: 'center',
    alignItems: 'center',
    paddingHorizontal: 12,
  },
  addBtn: {
    width: 50,
    height: 50,
    borderRadius: 25,
    backgroundColor: colors.primary,
    alignItems: 'center',
    justifyContent: 'center',
    elevation: 4,
    shadowColor: colors.text,
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.25,
    shadowRadius: 3.84,
  },
});