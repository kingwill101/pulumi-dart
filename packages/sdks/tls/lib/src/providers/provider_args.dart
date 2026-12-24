// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../index/provider_proxy.dart';

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  /// Proxy used by resources and data sources that connect to external endpoints.
  final pulumi.Input<ProviderProxy?>? proxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'proxy':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderProxy,
            Map<String, dynamic>
          >(proxy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      proxy: pulumi.decodeOptionalObjectInput(
        map['proxy'],
        ProviderProxy.fromMap,
      ),
    );
  }
}
