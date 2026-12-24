// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificatesCertificate({
  required final pulumi.Input<String> certificate,
  required final pulumi.Input<String> created,
  required final pulumi.Input<List<String>> domainNames,
  required final pulumi.Input<String> fingerprint,
  required final pulumi.Input<int> id,
  required final pulumi.Input<Map<String, String>> labels,
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> notValidAfter,
  required final pulumi.Input<String> notValidBefore,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'created': created,
      'domainNames': domainNames,
      'fingerprint': fingerprint,
      'id': id,
      'labels': labels,
      'name': ?name,
      'notValidAfter': notValidAfter,
      'notValidBefore': notValidBefore,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      domainNames: pulumi.decodeInput(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fingerprint: pulumi.decodeInput(map['fingerprint'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notValidAfter: pulumi.decodeInput(
        map['notValidAfter'],
        pulumi.decodeString,
      ),
      notValidBefore: pulumi.decodeInput(
        map['notValidBefore'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
