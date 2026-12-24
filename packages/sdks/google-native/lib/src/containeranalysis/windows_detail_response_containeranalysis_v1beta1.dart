// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'knowledge_base_response_containeranalysis_v1beta1.dart';

class const WindowsDetailResponseContaineranalysisV1beta1({
  /// The CPE URI in [cpe format](https://cpe.mitre.org/specification/) in which the vulnerability manifests. Examples include distro or storage location for vulnerable jar.
  required final pulumi.Input<String> cpeUri,

  /// The description of the vulnerability.
  required final pulumi.Input<String> description,

  /// The names of the KBs which have hotfixes to mitigate this vulnerability. Note that there may be multiple hotfixes (and thus multiple KBs) that mitigate a given vulnerability. Currently any listed kb's presence is considered a fix.
  required final pulumi.Input<
    List<KnowledgeBaseResponseContaineranalysisV1beta1>
  >
  fixingKbs,

  /// The name of the vulnerability.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpeUri': cpeUri,
      'description': description,
      'fixingKbs':
          pulumi.Input.mapInputValue<
            List<KnowledgeBaseResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            fixingKbs,
            (value) =>
                pulumi.Input.encodeList<
                  KnowledgeBaseResponseContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpeUri: pulumi.decodeInput(map['cpeUri'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      fixingKbs: pulumi.decodeInput(
        map['fixingKbs'],
        (value) => pulumi.decodeObjectList(
          value,
          KnowledgeBaseResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
