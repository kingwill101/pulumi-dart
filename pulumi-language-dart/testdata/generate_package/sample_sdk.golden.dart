// FILE: config/config.dart
// ignore_for_file: unused_element, unnecessary_cast

import 'dart:convert';
import 'package:pulumi/pulumi.dart' as pulumi;
import '../index/widget_metadata.dart';
import '../index/widget_mode.dart';

/// Configuration values for the sample package.
class SampleConfig {
  const SampleConfig();

  String? _raw(String key) {
    final deployment = pulumi.Deployment.instance;
    return deployment.getConfig(key);
  }

  bool _isSecret(String key) {
    final deployment = pulumi.Deployment.instance;
    return deployment.isConfigSecret(key);
  }

  bool? get enabled {
    final raw = _raw('enabled');
    return (raw).toBool();
  }

  bool get enabledIsSecret => _isSecret('enabled');

  WidgetMetadata? get metadata {
    final raw = _raw('metadata');
    return pulumi.decodeOptional(raw, (value) => pulumi.decodeObject(jsonDecode(value), WidgetMetadata.fromMap));
  }

  bool get metadataIsSecret => _isSecret('metadata');

  WidgetMode? get mode {
    final raw = _raw('mode');
    return switch (raw) { null => null, final guardedValue => WidgetMode.fromValue(guardedValue as String) };
  }

  WidgetMode requireMode() {
    final value = mode;
    if (value == null) {
      throw ArgumentError("Missing required config value 'mode'.");
    }
    return value;
  }

  bool get modeIsSecret => _isSecret('mode');

  String? get region {
    final raw = _raw('region');
    return raw;
  }

  String requireRegion() {
    final value = region;
    if (value == null) {
      throw ArgumentError("Missing required config value 'region'.");
    }
    return value;
  }

  bool get regionIsSecret => _isSecret('region');

  int? get replicas {
    final raw = _raw('replicas');
    return (raw).toInt();
  }

  bool get replicasIsSecret => _isSecret('replicas');

}

const config = SampleConfig();

// FILE: index.dart
export 'index/functions.dart';
export 'index/get_widget_details_args.dart';
export 'index/get_widget_details_result.dart';
export 'index/widget.dart';
export 'index/widget_args.dart';
export 'index/widget_metadata.dart';
export 'index/widget_mode.dart';

// FILE: index/functions.dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_widget_details_args.dart';
import 'get_widget_details_result.dart';

/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_widget_details_args_doc}
/// [options] Invoke options controlling this call.
Future<GetWidgetDetailsResult> getWidgetDetails(
  GetWidgetDetailsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'sample:index:getWidgetDetails',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetWidgetDetailsResult.fromMap(result);
}

pulumi.Output<GetWidgetDetailsResult> getWidgetDetailsOutput(
  GetWidgetDetailsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi.invokeOutput<Map<String, dynamic>>(
    'sample:index:getWidgetDetails',
    pulumi.Input.mapToInputs(args.toMap()),
    options: options,
  ).apply(GetWidgetDetailsResult.fromMap);
}

// FILE: index/get_widget_details_args.dart
// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_widget_details_args_doc}
/// Arguments for getWidgetDetails.
/// {@endtemplate}
/// {@macro pulumi_index_get_widget_details_args_doc}
class const GetWidgetDetailsArgs({
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}

// FILE: index/get_widget_details_result.dart
// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'widget_metadata.dart';
import 'widget_mode.dart';

/// Result data returned by getWidgetDetails.
class const GetWidgetDetailsResult({
  final WidgetMetadata? metadata,
  final WidgetMode? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata': ?metadata?.toMap(),
      'mode': ?mode?.wireValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeNullableObject(map['metadata'], WidgetMetadata.fromMap),
      mode: pulumi.decodeEnumOptional(map['mode'], WidgetMode.fromValue),
    );
  }
}

// FILE: index/widget.dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'widget_args.dart';
import 'widget_mode.dart';

class Widget extends pulumi.CustomResource {
  late final pulumi.Output<String> arn;
  late final pulumi.Output<WidgetMode> mode;

  /// Creates a new [Widget].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Widget]. {@macro pulumi_index_widget_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Widget(
    String name, {
    WidgetArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'sample:index:Widget',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '1.2.3').merge(options),
        ) {
    arn = registerOutput<String>('arn');
    mode = registerOutput<WidgetMode>('mode', decoder: (raw) => pulumi.decodeEnumOptional(raw, WidgetMode.fromValue));
  }

  /// Creates a typed reference to an existing [Widget] resource.
  Widget.reference(String urn)
    : super(
        'sample:index:Widget',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    mode = registerOutput<WidgetMode>('mode', decoder: (raw) => pulumi.decodeEnumOptional(raw, WidgetMode.fromValue));
  }
}

// FILE: index/widget_args.dart
// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'widget_metadata.dart';
import 'widget_mode.dart';

/// {@template pulumi_index_widget_args_doc}
/// The set of arguments for Widget.
/// {@endtemplate}
/// {@macro pulumi_index_widget_args_doc}
class const WidgetArgs({
  final pulumi.Input<WidgetMetadata?>? metadata,
  required final pulumi.Input<WidgetMode> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata': ?pulumi.Input.mapOptionalInputValue<WidgetMetadata, Map<String, dynamic>>(metadata, (value) => value.toMap()),
      'mode': pulumi.Input.mapInputValue<WidgetMode, String>(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalObjectInput(map['metadata'], WidgetMetadata.fromMap),
      mode: pulumi.decodeEnumInput(map['mode'], WidgetMode.fromValue),
    );
  }
}

// FILE: index/widget_metadata.dart
// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'widget_mode.dart';

class const WidgetMetadata({
  required final pulumi.Input<WidgetMode> mode,
  required final pulumi.Input<String> owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': pulumi.Input.mapInputValue<WidgetMode, String>(mode, (value) => value.wireValue),
      'owner': owner,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumInput(map['mode'], WidgetMode.fromValue),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
    );
  }
}

// FILE: index/widget_mode.dart
import 'package:pulumi/pulumi.dart' as pulumi;

enum WidgetMode(@override final String wireValue) implements pulumi.PulumiEnum<String> {
  readOnly("read-only"),
  readWrite("read-write");

  static WidgetMode fromValue(String value) => switch (value) {
    "read-only" => .readOnly,
    "read-write" => .readWrite,
    _ => throw ArgumentError('Unknown WidgetMode value: $value'),
  };
}

// FILE: providers.dart
export 'providers/provider_provider.dart';

// FILE: providers/provider_provider.dart
import 'package:pulumi/pulumi.dart' as pulumi;

class ProviderProvider extends pulumi.ProviderResource {
  /// Creates a new [ProviderProvider].
  /// [name] The Pulumi resource name.
  /// [options] Resource options controlling this resource's behavior.
  ProviderProvider(
    String name, {
    pulumi.CustomResourceOptions? options,
  }) : super(
          'sample',
          name,
          const <String, pulumi.Input<dynamic>>{},
          pulumi.CustomResourceOptions(version: '1.2.3').merge(options),
        );
}
