// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'functions_deployment.dart';
import 'functions_runtime.dart';
import 'functions_scale_and_concurrency.dart';
import 'functions_site_update_strategy.dart';

/// Function app configuration.
class const FunctionAppConfig({
  /// Function app deployment configuration.
  final pulumi.Input<FunctionsDeployment?>? deployment,

  /// Function app runtime settings.
  final pulumi.Input<FunctionsRuntime?>? runtime,

  /// Function app scale and concurrency settings.
  final pulumi.Input<FunctionsScaleAndConcurrency?>? scaleAndConcurrency,

  /// Function app site update strategy configuration.
  final pulumi.Input<FunctionsSiteUpdateStrategy?>? siteUpdateStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsDeployment,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'runtime':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsRuntime,
            Map<String, dynamic>
          >(runtime, (value) => value.toMap()),
      'scaleAndConcurrency':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsScaleAndConcurrency,
            Map<String, dynamic>
          >(scaleAndConcurrency, (value) => value.toMap()),
      'siteUpdateStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsSiteUpdateStrategy,
            Map<String, dynamic>
          >(siteUpdateStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        FunctionsDeployment.fromMap,
      ),
      runtime: pulumi.decodeOptionalObjectInput(
        map['runtime'],
        FunctionsRuntime.fromMap,
      ),
      scaleAndConcurrency: pulumi.decodeOptionalObjectInput(
        map['scaleAndConcurrency'],
        FunctionsScaleAndConcurrency.fromMap,
      ),
      siteUpdateStrategy: pulumi.decodeOptionalObjectInput(
        map['siteUpdateStrategy'],
        FunctionsSiteUpdateStrategy.fromMap,
      ),
    );
  }
}
