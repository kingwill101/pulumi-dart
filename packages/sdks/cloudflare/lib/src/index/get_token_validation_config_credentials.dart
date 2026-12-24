// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_config_credentials_key.dart';

class const GetTokenValidationConfigCredentials({
  required final pulumi.Input<List<GetTokenValidationConfigCredentialsKey>>
  keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keys':
          pulumi.Input.mapInputValue<
            List<GetTokenValidationConfigCredentialsKey>,
            List<Map<String, dynamic>>
          >(
            keys,
            (value) =>
                pulumi.Input.encodeList<
                  GetTokenValidationConfigCredentialsKey,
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
          GetTokenValidationConfigCredentialsKey.fromMap,
        ),
      ),
    );
  }
}
