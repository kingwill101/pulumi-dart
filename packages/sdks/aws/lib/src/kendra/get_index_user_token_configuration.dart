// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_index_user_token_configuration_json_token_type_configuration.dart';
import 'get_index_user_token_configuration_jwt_token_type_configuration.dart';

class const GetIndexUserTokenConfiguration({
  /// Block that specifies the information about the JSON token type configuration. Detailed below.
  required final pulumi.Input<
    List<GetIndexUserTokenConfigurationJsonTokenTypeConfiguration>
  >
  jsonTokenTypeConfigurations,

  /// Block that specifies the information about the JWT token type configuration. Detailed below.
  required final pulumi.Input<
    List<GetIndexUserTokenConfigurationJwtTokenTypeConfiguration>
  >
  jwtTokenTypeConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonTokenTypeConfigurations':
          pulumi.Input.mapInputValue<
            List<GetIndexUserTokenConfigurationJsonTokenTypeConfiguration>,
            List<Map<String, dynamic>>
          >(
            jsonTokenTypeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetIndexUserTokenConfigurationJsonTokenTypeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jwtTokenTypeConfigurations':
          pulumi.Input.mapInputValue<
            List<GetIndexUserTokenConfigurationJwtTokenTypeConfiguration>,
            List<Map<String, dynamic>>
          >(
            jwtTokenTypeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetIndexUserTokenConfigurationJwtTokenTypeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonTokenTypeConfigurations: pulumi.decodeInput(
        map['jsonTokenTypeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexUserTokenConfigurationJsonTokenTypeConfiguration.fromMap,
        ),
      ),
      jwtTokenTypeConfigurations: pulumi.decodeInput(
        map['jwtTokenTypeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexUserTokenConfigurationJwtTokenTypeConfiguration.fromMap,
        ),
      ),
    );
  }
}
