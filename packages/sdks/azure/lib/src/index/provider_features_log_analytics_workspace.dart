// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesLogAnalyticsWorkspace({
  final pulumi.Input<bool?>? permanentlyDeleteOnDestroy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permanentlyDeleteOnDestroy': ?permanentlyDeleteOnDestroy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permanentlyDeleteOnDestroy: pulumi.decodeOptionalInput(
        map['permanentlyDeleteOnDestroy'],
        pulumi.decodeBool,
      ),
    );
  }
}
