// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SoftwareUpdateConfigurationWindows({
  /// Specifies the list of update classification. Possible values are `Unclassified`, `Critical`, `Security`, `UpdateRollup`, `FeaturePack`, `ServicePack`, `Definition`, `Tools` and `Updates`.
  required final pulumi.Input<List<String>> classificationsIncludeds,

  /// Specifies a list of knowledge base numbers excluded.
  final pulumi.Input<List<String>?>? excludedKnowledgeBaseNumbers,

  /// Specifies a list of knowledge base numbers included.
  final pulumi.Input<List<String>?>? includedKnowledgeBaseNumbers,

  /// Specifies the reboot settings after software update, possible values are `IfRequired`, `Never`, `RebootOnly` and `Always`. Defaults to `IfRequired`.
  final pulumi.Input<String?>? reboot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationsIncludeds': classificationsIncludeds,
      'excludedKnowledgeBaseNumbers': ?excludedKnowledgeBaseNumbers,
      'includedKnowledgeBaseNumbers': ?includedKnowledgeBaseNumbers,
      'reboot': ?reboot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationsIncludeds: pulumi.decodeInput(
        map['classificationsIncludeds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedKnowledgeBaseNumbers: pulumi.decodeOptionalInput(
        map['excludedKnowledgeBaseNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedKnowledgeBaseNumbers: pulumi.decodeOptionalInput(
        map['includedKnowledgeBaseNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reboot: pulumi.decodeOptionalInput(map['reboot'], pulumi.decodeString),
    );
  }
}
