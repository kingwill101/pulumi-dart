// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'functions_deployment_response.dart';
import 'functions_runtime_response.dart';
import 'functions_scale_and_concurrency_response.dart';
import 'functions_site_update_strategy_response.dart';

/// Function app configuration.
class const FunctionAppConfigResponse({
  /// Function app deployment configuration.
  final pulumi.Input<FunctionsDeploymentResponse?>? deployment,

  /// Function app runtime settings.
  final pulumi.Input<FunctionsRuntimeResponse?>? runtime,

  /// Function app scale and concurrency settings.
  final pulumi.Input<FunctionsScaleAndConcurrencyResponse?>?
  scaleAndConcurrency,

  /// Function app site update strategy configuration.
  final pulumi.Input<FunctionsSiteUpdateStrategyResponse?>? siteUpdateStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsDeploymentResponse,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'runtime':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsRuntimeResponse,
            Map<String, dynamic>
          >(runtime, (value) => value.toMap()),
      'scaleAndConcurrency':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsScaleAndConcurrencyResponse,
            Map<String, dynamic>
          >(scaleAndConcurrency, (value) => value.toMap()),
      'siteUpdateStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsSiteUpdateStrategyResponse,
            Map<String, dynamic>
          >(siteUpdateStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        FunctionsDeploymentResponse.fromMap,
      ),
      runtime: pulumi.decodeOptionalObjectInput(
        map['runtime'],
        FunctionsRuntimeResponse.fromMap,
      ),
      scaleAndConcurrency: pulumi.decodeOptionalObjectInput(
        map['scaleAndConcurrency'],
        FunctionsScaleAndConcurrencyResponse.fromMap,
      ),
      siteUpdateStrategy: pulumi.decodeOptionalObjectInput(
        map['siteUpdateStrategy'],
        FunctionsSiteUpdateStrategyResponse.fromMap,
      ),
    );
  }
}
