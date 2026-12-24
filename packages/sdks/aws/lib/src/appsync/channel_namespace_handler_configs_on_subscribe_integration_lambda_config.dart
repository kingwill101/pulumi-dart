// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelNamespaceHandlerConfigsOnSubscribeIntegrationLambdaConfig({
  /// Invocation type for a Lambda data source. Valid values: `REQUEST_RESPONSE`, `EVENT`.
  final pulumi.Input<String?>? invokeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'invokeType': ?invokeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      invokeType: pulumi.decodeOptionalInput(
        map['invokeType'],
        pulumi.decodeString,
      ),
    );
  }
}
