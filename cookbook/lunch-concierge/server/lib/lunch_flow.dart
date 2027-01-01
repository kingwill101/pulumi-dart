import 'dart:convert';
import 'dart:io';

import 'package:aws_client/bedrock_runtime.dart' as bedrock;
import 'package:genkit/genkit.dart';
import 'package:genkit_vertexai/genkit_vertexai.dart';
import 'package:lunch_concierge_shared/schema.dart';

import 'db.dart';
import 'runtime_config.dart';

final class LunchFlowBundle {
  const LunchFlowBundle({required this.ai, required this.flow});

  final Genkit ai;
  final Flow<LunchRequest, LunchResponse, void, void> flow;
}

Future<LunchFlowBundle> createLunchFlow() async {
  final config = LunchRuntimeConfig.fromEnvironment();
  final repository = LunchHistoryRepository(config: config);
  final ai = Genkit(
    plugins: config.aiProvider == 'vertex'
        ? [vertexAI(projectId: config.projectId, location: config.region)]
        : const [],
  );

  final flow = ai.defineFlow(
    name: 'suggestLunch',
    inputSchema: LunchRequest.$schema,
    outputSchema: LunchResponse.$schema,
    fn: (input, _) async {
      stderr.writeln(
        'suggestLunch started: area=${input.area}, mood=${input.mood}, '
        'budgetYen=${input.budgetYen}',
      );
      final LunchResponse output;
      try {
        if (config.aiProvider == 'stub') {
          output = _stubResponse(input);
        } else if (config.aiProvider == 'bedrock') {
          output = await _bedrockResponse(config, input);
        } else {
          final response = await ai.generate(
            model: vertexAI.gemini('gemini-2.5-flash'),
            prompt: _lunchPrompt(input),
            outputSchema: LunchResponse.$schema,
          );
          switch (response.output) {
            case final LunchResponse value:
              output = value;
            case null:
              stderr.writeln(
                'suggestLunch generate returned null schema output',
              );
              throw GenkitException(
                'Vertex AI response did not match LunchResponse.',
                status: StatusCodes.INTERNAL,
              );
          }
        }
      } on Exception catch (error, stackTrace) {
        stderr.writeln('suggestLunch generate failed: $error');
        stderr.writeln(stackTrace);
        rethrow;
      }
      stderr.writeln(
        'suggestLunch generated ${output.suggestions.length} items',
      );

      try {
        await repository.save(input, output);
        stderr.writeln('suggestLunch history saved');
      } on Exception catch (error, stackTrace) {
        stderr.writeln('suggestLunch history save failed: $error');
        stderr.writeln(stackTrace);
      }
      return output;
    },
  );

  return LunchFlowBundle(ai: ai, flow: flow);
}

Future<LunchResponse> _bedrockResponse(
  LunchRuntimeConfig config,
  LunchRequest input,
) async {
  final client = bedrock.BedrockRuntime(region: config.region);
  try {
    final response = await client.converse(
      modelId: config.bedrockModelId,
      messages: [
        bedrock.Message(
          role: bedrock.ConversationRole.user,
          content: [bedrock.ContentBlock(text: _lunchPrompt(input))],
        ),
      ],
      inferenceConfig: bedrock.InferenceConfiguration(
        maxTokens: 600,
        temperature: 0.2,
      ),
    );
    final text =
        response.output.message?.content
            .map((block) => block.text)
            .whereType<String>()
            .join() ??
        '';
    final decoded = jsonDecode(_extractJsonObject(text));
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Bedrock response was not a JSON object.');
    }
    return LunchResponse.fromJson(decoded);
  } on FormatException catch (error, stackTrace) {
    stderr.writeln('Bedrock response parsing failed: $error');
    stderr.writeln(stackTrace);
    throw GenkitException(
      'Bedrock response did not match LunchResponse.',
      status: StatusCodes.INTERNAL,
    );
  } finally {
    client.close();
  }
}

String _lunchPrompt(LunchRequest input) =>
    '''
You are a lunch concierge for Japan.

Area: ${input.area}
Mood: ${input.mood}
Budget: ${input.budgetYen} JPY

Suggest exactly three lunch options that match these constraints.
Keep the reasons brief and mention why each option makes it easy to return to
work or study in the afternoon.

Return only valid JSON with this exact shape:
{
  "message": "short helpful summary",
  "suggestions": [
    {
      "name": "restaurant or meal name",
      "reason": "brief reason",
      "estimatedPriceYen": 1000
    }
  ]
}
''';

String _extractJsonObject(String text) {
  final fenced = RegExp(
    r'```(?:json)?\s*([\s\S]*?)\s*```',
    caseSensitive: false,
  ).firstMatch(text);
  if (fenced != null) {
    return fenced.group(1)!;
  }
  final start = text.indexOf('{');
  final end = text.lastIndexOf('}');
  if (start >= 0 && end > start) {
    return text.substring(start, end + 1);
  }
  return text;
}

LunchResponse _stubResponse(LunchRequest input) {
  return LunchResponse(
    message:
        'Here are lunch options that make it easy to get back to your afternoon.',
    suggestions: [
      LunchSuggestion(
        name: '${input.area} set meal',
        reason: 'A quick option that matches your ${input.mood} mood.',
        estimatedPriceYen: input.budgetYen.clamp(300, 50000),
      ),
      LunchSuggestion(
        name: '${input.area} soba',
        reason:
            'A light choice that helps you get back to work or study quickly.',
        estimatedPriceYen: (input.budgetYen * 0.8).round().clamp(300, 50000),
      ),
      LunchSuggestion(
        name: '${input.area} curry',
        reason: 'A satisfying option that stays within your budget.',
        estimatedPriceYen: (input.budgetYen * 0.9).round().clamp(300, 50000),
      ),
    ],
  );
}
