// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'knowledge_base_response.dart';

class const WindowsDetailResponse({
  /// The [CPE URI](https://cpe.mitre.org/specification/) this vulnerability affects.
  required final pulumi.Input<String> cpeUri,

  /// The description of this vulnerability.
  required final pulumi.Input<String> description,

  /// The names of the KBs which have hotfixes to mitigate this vulnerability. Note that there may be multiple hotfixes (and thus multiple KBs) that mitigate a given vulnerability. Currently any listed KBs presence is considered a fix.
  required final pulumi.Input<List<KnowledgeBaseResponse>> fixingKbs,

  /// The name of this vulnerability.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpeUri': cpeUri,
      'description': description,
      'fixingKbs':
          pulumi.Input.mapInputValue<
            List<KnowledgeBaseResponse>,
            List<Map<String, dynamic>>
          >(
            fixingKbs,
            (value) =>
                pulumi.Input.encodeList<
                  KnowledgeBaseResponse,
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
        (value) =>
            pulumi.decodeObjectList(value, KnowledgeBaseResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
