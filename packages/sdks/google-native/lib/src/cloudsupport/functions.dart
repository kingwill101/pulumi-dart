import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_case_args.dart';
import 'get_case_cloudsupport_v2beta_args.dart';
import 'get_case_cloudsupport_v2beta_result.dart';
import 'get_case_result.dart';

/// Retrieve a case. EXAMPLES: cURL: ```shell case="projects/some-project/cases/16033687" curl \ --header "Authorization: Bearer $(gcloud auth print-access-token)" \ "https://cloudsupport.googleapis.com/v2/$case" ``` Python: ```python import googleapiclient.discovery api_version = "v2" supportApiService = googleapiclient.discovery.build( serviceName="cloudsupport", version=api_version, discoveryServiceUrl=f"https://cloudsupport.googleapis.com/$discovery/rest?version={api_version}", ) request = supportApiService.cases().get( name="projects/some-project/cases/43595344", ) print(request.execute()) ```
/// [args] Arguments passed to this invoke. {@macro pulumi_cloudsupport_v2_get_case_args_doc}
/// [options] Invoke options controlling this call.
Future<GetCaseResult> getCase(
  GetCaseArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'google-native:cloudsupport/v2:getCase',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetCaseResult.fromMap(result);
}

pulumi.Output<GetCaseResult> getCaseOutput(
  GetCaseArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'google-native:cloudsupport/v2:getCase',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetCaseResult.fromMap);
}

/// Retrieve a case. EXAMPLES: cURL: ```shell case="projects/some-project/cases/16033687" curl \ --header "Authorization: Bearer $(gcloud auth print-access-token)" \ "https://cloudsupport.googleapis.com/v2/$case" ``` Python: ```python import googleapiclient.discovery api_version = "v2" supportApiService = googleapiclient.discovery.build( serviceName="cloudsupport", version=api_version, discoveryServiceUrl=f"https://cloudsupport.googleapis.com/$discovery/rest?version={api_version}", ) request = supportApiService.cases().get( name="projects/some-project/cases/43595344", ) print(request.execute()) ```
/// [args] Arguments passed to this invoke. {@macro pulumi_cloudsupport_v2beta_get_case_cloudsupport_v2beta_args_doc}
/// [options] Invoke options controlling this call.
Future<GetCaseCloudsupportV2betaResult> getCaseCloudsupportV2beta(
  GetCaseCloudsupportV2betaArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'google-native:cloudsupport/v2beta:getCase',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetCaseCloudsupportV2betaResult.fromMap(result);
}

pulumi.Output<GetCaseCloudsupportV2betaResult> getCaseCloudsupportV2betaOutput(
  GetCaseCloudsupportV2betaArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'google-native:cloudsupport/v2beta:getCase',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetCaseCloudsupportV2betaResult.fromMap);
}
