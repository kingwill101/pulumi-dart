// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_configs_result_credentials_key.dart';

class const GetTokenValidationConfigsResultCredentials({
  required final pulumi.Input<
    List<GetTokenValidationConfigsResultCredentialsKey>
  >
  keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keys':
          pulumi.Input.mapInputValue<
            List<GetTokenValidationConfigsResultCredentialsKey>,
            List<Map<String, dynamic>>
          >(
            keys,
            (value) =>
                pulumi.Input.encodeList<
                  GetTokenValidationConfigsResultCredentialsKey,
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
          GetTokenValidationConfigsResultCredentialsKey.fromMap,
        ),
      ),
    );
  }
}
