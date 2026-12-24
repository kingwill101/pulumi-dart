// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// State Store Resource Rule properties.
class const StateStoreResourceRuleResponse({
  /// Allowed keyTypes pattern, string, binary. The key type used for matching, for example pattern tries to match the key to a glob-style pattern and string checks key is equal to value provided in keys.
  required final pulumi.Input<String> keyType,

  /// Give access to state store keys for the corresponding principals defined. When key type is pattern set glob-style pattern (e.g., '*', 'clients/*').
  required final pulumi.Input<List<String>> keys,

  /// Give access for `Read`, `Write` and `ReadWrite` access level.
  required final pulumi.Input<String> method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyType': keyType,
      'keys': keys,
      'method': method,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      keys: pulumi.decodeInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
    );
  }
}
