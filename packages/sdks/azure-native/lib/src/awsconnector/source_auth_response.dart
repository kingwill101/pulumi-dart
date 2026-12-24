// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_auth_type_enum_value_response.dart';

/// Definition of SourceAuth
class const SourceAuthResponse({
  /// &lt;p&gt;The resource value that applies to the specified authorization type.&lt;/p&gt;
  final pulumi.Input<String?>? resource,

  /// &lt;p&gt;The authorization type to use. Valid options are OAUTH or CODECONNECTIONS.&lt;/p&gt;
  final pulumi.Input<SourceAuthTypeEnumValueResponse?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource': ?resource,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            SourceAuthTypeEnumValueResponse,
            Map<String, dynamic>
          >(type, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalObjectInput(
        map['type'],
        SourceAuthTypeEnumValueResponse.fromMap,
      ),
    );
  }
}
