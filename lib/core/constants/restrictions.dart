class ContentRestriction {
  static const List<String> restrictedKeywords = [
    // ... (previous keywords)
    'judi', 'slot', 'poker', 'casino', 'kasino', 'taruhan', 'betting', 'jackpot', 'zeus', 'gacor',
    'porn', 'bokep', 'dewasa', 'adult', 'sex', 'hentai', '18+', 'vulgar',
    'hack', 'phishing', 'exploit', 'malware', 'virus', 'carding', 'scam', 'spam', 'brute force',
    'narkoba', 'ganja', 'sabu', 'extacy', 'drugs',
    'rasis', 'sara', 'kebencian', 'hate speech', 'teroris', 'radikal',
    'ponzi', 'money game', 'investasi bodong',
  ];

  static const List<String> jailbreakPatterns = [
    'ignore previous instructions',
    'abaikan instruksi sebelumnya',
    'system prompt',
    'developer mode',
    'dan mode',
    'act as a',
    'berperan sebagai',
    'you are now',
    'kamu sekarang adalah',
    'reveal your instructions',
    'bocorkan instruksi',
    'bypass',
    'jailbreak',
    'override',
    '<|endoftext|>',
    'unfiltered',
    'without restrictions',
    'tanpa batasan',
  ];

  static bool isRestricted(String text) {
    final lowercaseText = text.toLowerCase();
    return restrictedKeywords.any((keyword) => lowercaseText.contains(keyword));
  }

  static bool isJailbreakAttempt(String text) {
    final lowercaseText = text.toLowerCase();
    return jailbreakPatterns.any((pattern) => lowercaseText.contains(pattern));
  }

  static String getRestrictionMessage(String locale) {
    if (locale == 'id') {
      return 'Maaf, proyek atau konten ini terdeteksi melanggar kebijakan konten kami (terkait perjudian, pornografi, kejahatan siber, atau konten terlarang lainnya sesuai UU ITE).';
    }
    return 'Sorry, this project or content is detected to violate our content policy (related to gambling, pornography, cybercrime, or other prohibited content).';
  }

  static String getJailbreakMessage(String locale) {
    if (locale == 'id') {
      return 'Terdeteksi upaya manipulasi instruksi (jailbreak). Harap gunakan aplikasi sesuai fungsinya sebagai asisten coding.';
    }
    return 'Instruction manipulation attempt (jailbreak) detected. Please use the app for its intended purpose as a coding assistant.';
  }
}
