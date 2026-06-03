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
    id: 'openrouter',
    name: 'OpenRouter',
    icon: '🚀',
    baseUrl: 'https://openrouter.ai/api/v1',
    defaultModel: 'qwen/qwen3-coder',
    registrationUrl: 'https://openrouter.ai/workspaces/default/keys',
    freeTierInfo: 'Context: 1.0M, Max Output: 262K',
  ),
  AiProviderConfig(
    id: 'alibaba',
    name: 'Alibaba Cloud',
    icon: '☁️',
    baseUrl: 'https://dashscope-intl.aliyuncs.com/compatible-mode/v1',
    defaultModel: 'qwen3-coder-plus',
    registrationUrl: 'https://bailian.console.alibabacloud.com/?apiKey=1',
    freeTierInfo: 'Context: 256K, Output: 8K',
  ),
  AiProviderConfig(
    id: 'mistral',
    name: 'Mistral AI',
    icon: '🌪️',
    baseUrl: 'https://api.mistral.ai/v1',
    defaultModel: 'codestral-latest',
    registrationUrl: 'https://console.mistral.ai/api-keys',
    freeTierInfo: 'Codestral (Context: 256K)',
  ),
  AiProviderConfig(
    id: 'kilo',
    name: 'Kilo Code',
    icon: '⚡',
    baseUrl: 'https://api.kilo.ai/api/gateway',
    defaultModel: 'grok-code-fast-1',
    registrationUrl: 'https://kilo.ai/',
    freeTierInfo: 'Grok Fast (Context: 256K)',
  ),
  AiProviderConfig(
    id: 'nscale',
    name: 'Nscale',
    icon: '⚖️',
    baseUrl: 'https://inference.api.nscale.com/v1',
    defaultModel: 'Qwen3-Coder-30B-A3B-Instruct',
    registrationUrl: 'https://console.nscale.com/',
    freeTierInfo: 'Qwen3 30B (Context: 256K)',
  ),
  AiProviderConfig(
    id: 'llm7',
    name: 'LLM7',
    icon: '🔢',
    baseUrl: 'https://api.llm7.io/v1',
    defaultModel: 'qwen2.5-coder-32b',
    registrationUrl: 'https://token.llm7.io/',
    freeTierInfo: 'Qwen2.5 32B (Context: 131K)',
  ),
  AiProviderConfig(
    id: 'ollama',
    name: 'Ollama Cloud',
    icon: '🦙',
    baseUrl: 'https://api.ollama.com',
    defaultModel: 'qwen3-coder:480b-cloud',
    registrationUrl: 'https://ollama.com/settings/keys',
    freeTierInfo: 'Qwen3 480B (Context: 128K)',
  ),
  AiProviderConfig(
    id: 'agentrouter',
    name: 'Agentrouter',
    icon: '🤖',
    baseUrl: 'https://agentrouter.org/v1',
    defaultModel: 'claude-3-5-haiku',
    registrationUrl: 'https://agentrouter.org/register?aff=f78x',
    freeTierInfo: 'Claude, Deepseek, GLM models',
  ),
];
