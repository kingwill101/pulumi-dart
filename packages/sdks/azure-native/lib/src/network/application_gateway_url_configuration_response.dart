// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Url configuration of the Actions set in Application Gateway.
class const ApplicationGatewayUrlConfigurationResponse({
  /// Url path which user has provided for url rewrite. Null means no path will be updated. Default value is null.
  final pulumi.Input<String?>? modifiedPath,

  /// Query string which user has provided for url rewrite. Null means no query string will be updated. Default value is null.
  final pulumi.Input<String?>? modifiedQueryString,

  /// If set as true, it will re-evaluate the url path map provided in path based request routing rules using modified path. Default value is false.
  final pulumi.Input<bool?>? reroute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modifiedPath': ?modifiedPath,
      'modifiedQueryString': ?modifiedQueryString,
      'reroute': ?reroute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modifiedPath: pulumi.decodeOptionalInput(
        map['modifiedPath'],
        pulumi.decodeString,
      ),
      modifiedQueryString: pulumi.decodeOptionalInput(
        map['modifiedQueryString'],
        pulumi.decodeString,
      ),
      reroute: pulumi.decodeOptionalInput(map['reroute'], pulumi.decodeBool),
    );
  }
}
