// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_flowhook_flowhook_args_doc}
/// The set of arguments for Flowhook.
/// {@endtemplate}
/// {@macro pulumi_apigee_flowhook_flowhook_args_doc}
class const FlowhookArgs({
  /// Flag that specifies whether execution should continue if the flow hook throws an exception. Set to true to continue execution. Set to false to stop execution if the flow hook throws an exception. Defaults to true.
  final pulumi.Input<bool?>? continueOnError,

  /// (Optional) Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the flow hook.
  final pulumi.Input<String?>? description,

  /// The resource ID of the environment.
  required final pulumi.Input<String> environment,

  /// Where in the API call flow the flow hook is invoked. Must be one of PreProxyFlowHook, PostProxyFlowHook, PreTargetFlowHook, or PostTargetFlowHook.
  required final pulumi.Input<String> flowHookPoint,

  /// The Apigee Organization associated with the environment
  required final pulumi.Input<String> orgId,

  /// Id of the Sharedflow attaching to a flowhook point.
  required final pulumi.Input<String> sharedflow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueOnError': ?continueOnError,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'environment': environment,
      'flowHookPoint': flowHookPoint,
      'orgId': orgId,
      'sharedflow': sharedflow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continueOnError: pulumi.decodeOptionalInput(
        map['continueOnError'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      flowHookPoint: pulumi.decodeInput(
        map['flowHookPoint'],
        pulumi.decodeString,
      ),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      sharedflow: pulumi.decodeInput(map['sharedflow'], pulumi.decodeString),
    );
  }
}
