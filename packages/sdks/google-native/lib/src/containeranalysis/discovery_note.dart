// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovery_note_analysis_kind.dart';

/// A note that indicates a type of analysis a provider would perform. This note exists in a provider's project. A `Discovery` occurrence is created in a consumer's project at the start of analysis.
class const DiscoveryNote({
  /// Immutable. The kind of analysis that is handled by this discovery.
  required final pulumi.Input<DiscoveryNoteAnalysisKind> analysisKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisKind':
          pulumi.Input.mapInputValue<DiscoveryNoteAnalysisKind, String>(
            analysisKind,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisKind: pulumi.decodeEnumInput(
        map['analysisKind'],
        DiscoveryNoteAnalysisKind.fromValue,
      ),
    );
  }
}
