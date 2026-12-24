// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_compute.dart';

class const PlatformCapabilities({
  final pulumi.Input<ConfidentialCompute?>? confidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialCompute':
          ?pulumi.Input.mapOptionalInputValue<
            ConfidentialCompute,
            Map<String, dynamic>
          >(confidentialCompute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialCompute: pulumi.decodeOptionalObjectInput(
        map['confidentialCompute'],
        ConfidentialCompute.fromMap,
      ),
    );
  }
}
