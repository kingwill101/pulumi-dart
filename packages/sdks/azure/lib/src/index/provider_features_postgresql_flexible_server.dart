// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesPostgresqlFlexibleServer({
  final pulumi.Input<bool?>? restartServerOnConfigurationValueChange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'restartServerOnConfigurationValueChange':
          ?restartServerOnConfigurationValueChange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      restartServerOnConfigurationValueChange: pulumi.decodeOptionalInput(
        map['restartServerOnConfigurationValueChange'],
        pulumi.decodeBool,
      ),
    );
  }
}
