// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_validation_config_credentials_key.dart';

class const TokenValidationConfigCredentials({
  required final pulumi.Input<List<TokenValidationConfigCredentialsKey>> keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keys':
          pulumi.Input.mapInputValue<
            List<TokenValidationConfigCredentialsKey>,
            List<Map<String, dynamic>>
          >(
            keys,
            (value) =>
                pulumi.Input.encodeList<
                  TokenValidationConfigCredentialsKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeInput(
        map['keys'],
        (value) => pulumi.decodeObjectList(
          value,
          TokenValidationConfigCredentialsKey.fromMap,
        ),
      ),
    );
  }
}
