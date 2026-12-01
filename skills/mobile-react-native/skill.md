---
name: mobile-react-native
description: Build cross-platform iOS and Android apps with React Native and Expo Router, skipping web SEO unless web-rendered.
---

# Skill: Mobile React Native / Expo

## Purpose
Build cross-platform iOS and Android applications using React Native (Expo SDK + TypeScript) aligned with `docs/API_CONTRACT.md` and `docs/UI_SPEC.md`.

## Architecture & Conventions
- **Routing:** Expo Router (`app/` file-based routing) or React Navigation with typed param lists.
- **Styling:** NativeWind (Tailwind for RN) or `StyleSheet.create` backed by `src/theme/tokens.ts` extracted from Stitch.
- **Safe Areas & Layout:** Wrap screens in `SafeAreaView` (`react-native-safe-area-context`), use `KeyboardAvoidingView` on forms, and `FlatList` / `FlashList` for scrollable lists (never `.map()` inside `ScrollView` for large datasets).
- **Storage & Auth:** Store auth tokens in `expo-secure-store` (never unencrypted `AsyncStorage`).

## Platform & Offline Resilience
- Handle iOS/Android platform differences explicitly (`Platform.OS`, shadow vs `elevation`).
- Configure `app.json` / `app.config.ts` with bundle identifiers, splash screen, adaptive icons, and deep-linking `scheme`.
- Provide graceful offline/network-error banners and retry actions.

## Note on SEO
- Skip `skills/seo-technical-content/skill.md` for native iOS/Android targets. Only apply web SEO if an Expo Web / universal web build is explicitly requested.
