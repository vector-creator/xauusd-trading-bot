/** @type {const} */
const themeColors = {
  primary: { light: '#1F2937', dark: '#FFD700' },
  background: { light: '#FFFFFF', dark: '#0F172A' },
  surface: { light: '#F9FAFB', dark: '#1E293B' },
  foreground: { light: '#111827', dark: '#F1F5F9' },
  muted: { light: '#6B7280', dark: '#94A3B8' },
  border: { light: '#E5E7EB', dark: '#334155' },
  success: { light: '#10B981', dark: '#34D399' },
  warning: { light: '#F59E0B', dark: '#FBBF24' },
  error: { light: '#EF4444', dark: '#F87171' },
  tint: { light: '#1F2937', dark: '#FFD700' },
};

// Add tint alias for compatibility
themeColors.tint = themeColors.primary;

module.exports = { themeColors };
