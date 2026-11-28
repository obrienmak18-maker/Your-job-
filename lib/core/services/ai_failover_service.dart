import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

enum AIProvider { groq, openRouter, openai, mistral, anthropic }

class AIFailoverService {
  const AIFailoverService();

  static const List<AIProvider> _defaultPriority = [
    AIProvider.groq, // Very fast, free tier
    AIProvider.openRouter, // Reliable fallback
    AIProvider.openai, // Paid/Project key
    AIProvider.mistral, // Alternative
    AIProvider.anthropic,
  ];

  Future<String> generateText({
    required String prompt,
    required String systemPrompt,
    List<AIProvider>? priority,
  }) async {
    final providers = priority ?? _defaultPriority;
    
    for (final provider in providers) {
      try {
        final result = await _tryProvider(provider, prompt, systemPrompt);
        if (result != null && result.isNotEmpty) {
          debugPrint('✅ Successfully used AI Provider: ${provider.name}');
          return result;
        }
      } catch (e) {
        debugPrint('❌ Provider ${provider.name} failed: $e. Falling back to next...');
        // Continue to the next provider
      }
    }
    
    throw Exception('All AI providers failed. Check your API quotas and network connection.');
  }

  Future<String?> _tryProvider(AIProvider provider, String prompt, String systemPrompt) async {
    switch (provider) {
      case AIProvider.groq:
        return _callGroq(prompt, systemPrompt);
      case AIProvider.openRouter:
        return _callOpenRouter(prompt, systemPrompt);
      case AIProvider.openai:
        return _callOpenAI(prompt, systemPrompt);
      case AIProvider.mistral:
        return _callMistral(prompt, systemPrompt);
      case AIProvider.anthropic:
        return _callAnthropic(prompt, systemPrompt);
    }
  }

  Future<String?> _callGroq(String prompt, String systemPrompt) async {
    final apiKey = dotenv.env['GROQ_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) return null;

    final response = await http.post(
      Uri.parse('https://api.groq.com/openai/v1/chat/completions'),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'llama-3.3-70b-versatile',
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          {'role': 'user', 'content': prompt},
        ],
      }),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    }
    throw Exception('Groq error: ${response.statusCode} - ${response.body}');
  }

  Future<String?> _callOpenRouter(String prompt, String systemPrompt) async {
    final apiKey = dotenv.env['OPENROUTER_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) return null;

    final response = await http.post(
      Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'google/gemini-2.5-flash',
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          {'role': 'user', 'content': prompt},
        ],
      }),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    }
    throw Exception('OpenRouter error: ${response.statusCode} - ${response.body}');
  }

  Future<String?> _callOpenAI(String prompt, String systemPrompt) async {
    final apiKey = dotenv.env['OPENAI_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) return null;

    final response = await http.post(
      Uri.parse('https://api.openai.com/v1/chat/completions'),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'gpt-4o-mini',
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          {'role': 'user', 'content': prompt},
        ],
      }),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    }
    throw Exception('OpenAI error: ${response.statusCode} - ${response.body}');
  }

  Future<String?> _callMistral(String prompt, String systemPrompt) async {
    final apiKey = dotenv.env['MISTRAL_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) return null;

    final response = await http.post(
      Uri.parse('https://api.mistral.ai/v1/chat/completions'),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'mistral-small-latest',
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          {'role': 'user', 'content': prompt},
        ],
      }),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    }
    throw Exception('Mistral error: ${response.statusCode} - ${response.body}');
  }

  Future<String?> _callAnthropic(String prompt, String systemPrompt) async {
    final apiKey = dotenv.env['ANTHROPIC_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) return null;

    final response = await http.post(
      Uri.parse('https://api.anthropic.com/v1/messages'),
      headers: {
        'x-api-key': apiKey,
        'anthropic-version': '2023-06-01',
        'Content-Type': 'application/json',
        'anthropic-dangerous-direct-browser-access': 'true',
      },
      body: jsonEncode({
        'model': 'claude-3-haiku-20240307',
        'max_tokens': 1024,
        'system': systemPrompt,
        'messages': [
          {'role': 'user', 'content': prompt},
        ],
      }),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['content'][0]['text'];
    }
    throw Exception('Anthropic error: ${response.statusCode} - ${response.body}');
  }
}
