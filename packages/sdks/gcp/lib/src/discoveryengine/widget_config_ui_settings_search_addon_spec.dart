// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WidgetConfigUiSettingsSearchAddonSpec({
  /// If true, generative answer add-on is disabled. Generative answer
  /// add-on includes natural language to filters and simple answers.
  final pulumi.Input<bool?>? generativeAnswerAddOnDisabled,

  /// If true, disables event re-ranking and personalization to optimize KPIs
  /// & personalize results.
  final pulumi.Input<bool?>? kpiPersonalizationAddOnDisabled,

  /// If true, semantic add-on is disabled. Semantic add-on includes
  /// embeddings and jetstream.
  final pulumi.Input<bool?>? semanticAddOnDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generativeAnswerAddOnDisabled': ?generativeAnswerAddOnDisabled,
      'kpiPersonalizationAddOnDisabled': ?kpiPersonalizationAddOnDisabled,
      'semanticAddOnDisabled': ?semanticAddOnDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generativeAnswerAddOnDisabled: pulumi.decodeOptionalInput(
        map['generativeAnswerAddOnDisabled'],
        pulumi.decodeBool,
      ),
      kpiPersonalizationAddOnDisabled: pulumi.decodeOptionalInput(
        map['kpiPersonalizationAddOnDisabled'],
        pulumi.decodeBool,
      ),
      semanticAddOnDisabled: pulumi.decodeOptionalInput(
        map['semanticAddOnDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
