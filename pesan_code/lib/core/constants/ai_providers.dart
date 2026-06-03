class AiProviderConfig {
  final String id;
  final String name;
  final String icon;
  final String baseUrl;
  final String defaultModel;
  final String registrationUrl;
  final String freeTierInfo;

  AiProviderConfig({
    required this.id,
    required this.name,
    required this.icon,
    required this.baseUrl,
    required this.defaultModel,
    required this.registrationUrl,
    required this.freeTierInfo,
  });
}

final List<AiProviderConfig> availableProviders = [
  AiProviderConfig(
    id: 'groq',
    name: 'Groq',
    icon: '🦙',
    baseUrl: 'https://api.groq.com/openai/v1',
    defaultModel: 'llama-3.3-70b-versatile',
    registrationUrl: 'https://console.groq.com/keys',
    freeTierInfo: '30 req/mnt gratis',
  ),
  AiProviderConfig(
    id: 'deepseek',
    name: 'DeepSeek',
    icon: '🧠',
    baseUrl: 'https://api.deepseek.com',
    defaultModel: 'deepseek-chat',
    registrationUrl: 'https://platform.deepseek.com/api_keys',
    freeTierInfo: 'Rate limit lunak',
  ),
  AiProviderConfig(
    id: 'gemini',
    name: 'Gemini',
    icon: '🌟',
    baseUrl: 'https://generativelanguage.googleapis.com/v1beta/openai/',
    defaultModel: 'gemini-1.5-flash',
    registrationUrl: 'https://aistudio.google.com/apikey',
    freeTierInfo: '15 RPM gratis',
  ),
];
