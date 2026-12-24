// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_service_spec_provider.dart';

class const VirtualServiceSpec({
  /// App Mesh object that is acting as the provider for a virtual service. You can specify a single virtual node or virtual router. See `provider` Block for details.
  final pulumi.Input<VirtualServiceSpecProvider?>? provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provider':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualServiceSpecProvider,
            Map<String, dynamic>
          >(provider, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: pulumi.decodeOptionalObjectInput(
        map['provider'],
        VirtualServiceSpecProvider.fromMap,
      ),
    );
  }
}
