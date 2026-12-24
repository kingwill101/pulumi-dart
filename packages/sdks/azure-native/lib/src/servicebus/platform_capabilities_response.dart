// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_compute_response.dart';

class const PlatformCapabilitiesResponse({
  final pulumi.Input<ConfidentialComputeResponse?>? confidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialCompute':
          ?pulumi.Input.mapOptionalInputValue<
            ConfidentialComputeResponse,
            Map<String, dynamic>
          >(confidentialCompute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialCompute: pulumi.decodeOptionalObjectInput(
        map['confidentialCompute'],
        ConfidentialComputeResponse.fromMap,
      ),
    );
  }
}
