// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  required final pulumi.Input<String> name,
  final pulumi.Input<String?>? pluginDownloadURL,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'pluginDownloadURL': ?pluginDownloadURL,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pluginDownloadURL: pulumi.decodeOptionalInput(map['pluginDownloadURL'], pulumi.decodeString),
    );
  }
}
