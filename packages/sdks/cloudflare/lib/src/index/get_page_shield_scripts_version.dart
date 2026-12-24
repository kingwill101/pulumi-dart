// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPageShieldScriptsVersion({
  /// The cryptomining score of the JavaScript content.
  required final pulumi.Input<int> cryptominingScore,

  /// The dataflow score of the JavaScript content. This field has been deprecated in favour of js*integrity*score.
  required final pulumi.Input<int> dataflowScore,

  /// The timestamp of when the script was last fetched.
  required final pulumi.Input<String> fetchedAt,

  /// The computed hash of the analyzed script.
  required final pulumi.Input<String> hash,

  /// The integrity score of the JavaScript content.
  required final pulumi.Input<int> jsIntegrityScore,

  /// The magecart score of the JavaScript content.
  required final pulumi.Input<int> magecartScore,

  /// The malware score of the JavaScript content.
  required final pulumi.Input<int> malwareScore,

  /// The obfuscation score of the JavaScript content. This field has been deprecated in favour of js*integrity*score.
  required final pulumi.Input<int> obfuscationScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptominingScore': cryptominingScore,
      'dataflowScore': dataflowScore,
      'fetchedAt': fetchedAt,
      'hash': hash,
      'jsIntegrityScore': jsIntegrityScore,
      'magecartScore': magecartScore,
      'malwareScore': malwareScore,
      'obfuscationScore': obfuscationScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptominingScore: pulumi.decodeInput(
        map['cryptominingScore'],
        pulumi.decodeInt,
      ),
      dataflowScore: pulumi.decodeInput(map['dataflowScore'], pulumi.decodeInt),
      fetchedAt: pulumi.decodeInput(map['fetchedAt'], pulumi.decodeString),
      hash: pulumi.decodeInput(map['hash'], pulumi.decodeString),
      jsIntegrityScore: pulumi.decodeInput(
        map['jsIntegrityScore'],
        pulumi.decodeInt,
      ),
      magecartScore: pulumi.decodeInput(map['magecartScore'], pulumi.decodeInt),
      malwareScore: pulumi.decodeInput(map['malwareScore'], pulumi.decodeInt),
      obfuscationScore: pulumi.decodeInput(
        map['obfuscationScore'],
        pulumi.decodeInt,
      ),
    );
  }
}
