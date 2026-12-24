// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_user_token_configurations_json_token_type_configuration.dart';
import 'index_user_token_configurations_jwt_token_type_configuration.dart';

class const IndexUserTokenConfigurations({
  /// Block that specifies the information about the JSON token type configuration. Detailed below.
  final pulumi.Input<IndexUserTokenConfigurationsJsonTokenTypeConfiguration?>?
  jsonTokenTypeConfiguration,

  /// Block that specifies the information about the JWT token type configuration. Detailed below.
  final pulumi.Input<IndexUserTokenConfigurationsJwtTokenTypeConfiguration?>?
  jwtTokenTypeConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonTokenTypeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IndexUserTokenConfigurationsJsonTokenTypeConfiguration,
            Map<String, dynamic>
          >(jsonTokenTypeConfiguration, (value) => value.toMap()),
      'jwtTokenTypeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IndexUserTokenConfigurationsJwtTokenTypeConfiguration,
            Map<String, dynamic>
          >(jwtTokenTypeConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonTokenTypeConfiguration: pulumi.decodeOptionalObjectInput(
        map['jsonTokenTypeConfiguration'],
        IndexUserTokenConfigurationsJsonTokenTypeConfiguration.fromMap,
      ),
      jwtTokenTypeConfiguration: pulumi.decodeOptionalObjectInput(
        map['jwtTokenTypeConfiguration'],
        IndexUserTokenConfigurationsJwtTokenTypeConfiguration.fromMap,
      ),
    );
  }
}
