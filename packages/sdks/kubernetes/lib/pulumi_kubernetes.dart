// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_kubernetes/admissionregistration_k8s_io.dart'
    as module_admissionregistration_k8s_io;
import 'package:pulumi_kubernetes/apiextensions_k8s_io.dart'
    as module_apiextensions_k8s_io;
import 'package:pulumi_kubernetes/apiregistration_k8s_io.dart'
    as module_apiregistration_k8s_io;
import 'package:pulumi_kubernetes/apps.dart' as module_apps;
import 'package:pulumi_kubernetes/auditregistration_k8s_io.dart'
    as module_auditregistration_k8s_io;
import 'package:pulumi_kubernetes/authentication_k8s_io.dart'
    as module_authentication_k8s_io;
import 'package:pulumi_kubernetes/authorization_k8s_io.dart'
    as module_authorization_k8s_io;
import 'package:pulumi_kubernetes/autoscaling.dart' as module_autoscaling;
import 'package:pulumi_kubernetes/batch.dart' as module_batch;
import 'package:pulumi_kubernetes/certificates_k8s_io.dart'
    as module_certificates_k8s_io;
import 'package:pulumi_kubernetes/coordination_k8s_io.dart'
    as module_coordination_k8s_io;
import 'package:pulumi_kubernetes/core.dart' as module_core;
import 'package:pulumi_kubernetes/discovery_k8s_io.dart'
    as module_discovery_k8s_io;
import 'package:pulumi_kubernetes/events_k8s_io.dart' as module_events_k8s_io;
import 'package:pulumi_kubernetes/extensions.dart' as module_extensions;
import 'package:pulumi_kubernetes/flowcontrol_apiserver_k8s_io.dart'
    as module_flowcontrol_apiserver_k8s_io;
import 'package:pulumi_kubernetes/helm_sh.dart' as module_helm_sh;
import 'package:pulumi_kubernetes/index.dart' as module_index;
import 'package:pulumi_kubernetes/kustomize.dart' as module_kustomize;
import 'package:pulumi_kubernetes/lifecycle_k8s_io.dart'
    as module_lifecycle_k8s_io;
import 'package:pulumi_kubernetes/meta.dart' as module_meta;
import 'package:pulumi_kubernetes/networking_k8s_io.dart'
    as module_networking_k8s_io;
import 'package:pulumi_kubernetes/node_k8s_io.dart' as module_node_k8s_io;
import 'package:pulumi_kubernetes/pkg.dart' as module_pkg;
import 'package:pulumi_kubernetes/policy.dart' as module_policy;
import 'package:pulumi_kubernetes/providers.dart' as module_providers;
import 'package:pulumi_kubernetes/rbac_authorization_k8s_io.dart'
    as module_rbac_authorization_k8s_io;
import 'package:pulumi_kubernetes/resource_k8s_io.dart'
    as module_resource_k8s_io;
import 'package:pulumi_kubernetes/scheduling_k8s_io.dart'
    as module_scheduling_k8s_io;
import 'package:pulumi_kubernetes/settings_k8s_io.dart'
    as module_settings_k8s_io;
import 'package:pulumi_kubernetes/storage_k8s_io.dart' as module_storage_k8s_io;
import 'package:pulumi_kubernetes/storagemigration_k8s_io.dart'
    as module_storagemigration_k8s_io;
import 'package:pulumi_kubernetes/yaml.dart' as module_yaml;

final admissionregistration_k8s_io =
    _AdmissionregistrationK8sIoModuleNamespace();
final apiextensions_k8s_io = _ApiextensionsK8sIoModuleNamespace();
final apiregistration_k8s_io = _ApiregistrationK8sIoModuleNamespace();
final apps = _AppsModuleNamespace();
final auditregistration_k8s_io = _AuditregistrationK8sIoModuleNamespace();
final authentication_k8s_io = _AuthenticationK8sIoModuleNamespace();
final authorization_k8s_io = _AuthorizationK8sIoModuleNamespace();
final autoscaling = _AutoscalingModuleNamespace();
final batch = _BatchModuleNamespace();
final certificates_k8s_io = _CertificatesK8sIoModuleNamespace();
final coordination_k8s_io = _CoordinationK8sIoModuleNamespace();
final core = _CoreModuleNamespace();
final discovery_k8s_io = _DiscoveryK8sIoModuleNamespace();
final events_k8s_io = _EventsK8sIoModuleNamespace();
final extensions = _ExtensionsModuleNamespace();
final flowcontrol_apiserver_k8s_io =
    _FlowcontrolApiserverK8sIoModuleNamespace();
final helm_sh = _HelmShModuleNamespace();
final index = _IndexModuleNamespace();
final kustomize = _KustomizeModuleNamespace();
final lifecycle_k8s_io = _LifecycleK8sIoModuleNamespace();
final meta = _MetaModuleNamespace();
final networking_k8s_io = _NetworkingK8sIoModuleNamespace();
final node_k8s_io = _NodeK8sIoModuleNamespace();
final pkg = _PkgModuleNamespace();
final policy = _PolicyModuleNamespace();
final providers = _ProvidersModuleNamespace();
final rbac_authorization_k8s_io = _RbacAuthorizationK8sIoModuleNamespace();
final resource_k8s_io = _ResourceK8sIoModuleNamespace();
final scheduling_k8s_io = _SchedulingK8sIoModuleNamespace();
final settings_k8s_io = _SettingsK8sIoModuleNamespace();
final storage_k8s_io = _StorageK8sIoModuleNamespace();
final storagemigration_k8s_io = _StoragemigrationK8sIoModuleNamespace();
final yaml = _YamlModuleNamespace();

class _AdmissionregistrationK8sIoModuleNamespace {
  _AdmissionregistrationK8sIoModuleNamespace();
  final ApplyConfiguration =
      module_admissionregistration_k8s_io.ApplyConfiguration.new;
  final ApplyConfigurationArgs =
      module_admissionregistration_k8s_io.ApplyConfiguration.new;
  final ApplyConfigurationPatch =
      module_admissionregistration_k8s_io.ApplyConfigurationPatch.new;
  final ApplyConfigurationPatchArgs =
      module_admissionregistration_k8s_io.ApplyConfigurationPatch.new;
  final AuditAnnotation =
      module_admissionregistration_k8s_io.AuditAnnotation.new;
  final AuditAnnotationArgs =
      module_admissionregistration_k8s_io.AuditAnnotation.new;
  final AuditAnnotationPatch =
      module_admissionregistration_k8s_io.AuditAnnotationPatch.new;
  final AuditAnnotationPatchArgs =
      module_admissionregistration_k8s_io.AuditAnnotationPatch.new;
  final ExpressionWarning =
      module_admissionregistration_k8s_io.ExpressionWarning.new;
  final ExpressionWarningArgs =
      module_admissionregistration_k8s_io.ExpressionWarning.new;
  final ExpressionWarningPatch =
      module_admissionregistration_k8s_io.ExpressionWarningPatch.new;
  final ExpressionWarningPatchArgs =
      module_admissionregistration_k8s_io.ExpressionWarningPatch.new;
  final JSONPatch = module_admissionregistration_k8s_io.JSONPatch.new;
  final JSONPatchArgs = module_admissionregistration_k8s_io.JSONPatch.new;
  final JSONPatchPatch = module_admissionregistration_k8s_io.JSONPatchPatch.new;
  final JSONPatchPatchArgs =
      module_admissionregistration_k8s_io.JSONPatchPatch.new;
  final MatchCondition = module_admissionregistration_k8s_io.MatchCondition.new;
  final MatchConditionArgs =
      module_admissionregistration_k8s_io.MatchCondition.new;
  final MatchConditionPatch =
      module_admissionregistration_k8s_io.MatchConditionPatch.new;
  final MatchConditionPatchArgs =
      module_admissionregistration_k8s_io.MatchConditionPatch.new;
  final MatchResources = module_admissionregistration_k8s_io.MatchResources.new;
  final MatchResourcesArgs =
      module_admissionregistration_k8s_io.MatchResources.new;
  final MatchResourcesPatch =
      module_admissionregistration_k8s_io.MatchResourcesPatch.new;
  final MatchResourcesPatchArgs =
      module_admissionregistration_k8s_io.MatchResourcesPatch.new;
  final MutatingAdmissionPolicy =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicy.new;
  final MutatingAdmissionPolicyArgs =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicy.new;
  final MutatingAdmissionPolicyBinding =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicyBinding.new;
  final MutatingAdmissionPolicyBindingArgs =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicyBinding.new;
  final MutatingAdmissionPolicyBindingList = module_admissionregistration_k8s_io
      .MutatingAdmissionPolicyBindingList
      .new;
  final MutatingAdmissionPolicyBindingListArgs =
      module_admissionregistration_k8s_io
          .MutatingAdmissionPolicyBindingList
          .new;
  final MutatingAdmissionPolicyBindingPatch =
      module_admissionregistration_k8s_io
          .MutatingAdmissionPolicyBindingPatch
          .new;
  final MutatingAdmissionPolicyBindingPatchArgs =
      module_admissionregistration_k8s_io
          .MutatingAdmissionPolicyBindingPatch
          .new;
  final MutatingAdmissionPolicyBindingSpec = module_admissionregistration_k8s_io
      .MutatingAdmissionPolicyBindingSpec
      .new;
  final MutatingAdmissionPolicyBindingSpecArgs =
      module_admissionregistration_k8s_io
          .MutatingAdmissionPolicyBindingSpec
          .new;
  final MutatingAdmissionPolicyBindingSpecPatch =
      module_admissionregistration_k8s_io
          .MutatingAdmissionPolicyBindingSpecPatch
          .new;
  final MutatingAdmissionPolicyBindingSpecPatchArgs =
      module_admissionregistration_k8s_io
          .MutatingAdmissionPolicyBindingSpecPatch
          .new;
  final MutatingAdmissionPolicyList =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicyList.new;
  final MutatingAdmissionPolicyListArgs =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicyList.new;
  final MutatingAdmissionPolicyPatch =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicyPatch.new;
  final MutatingAdmissionPolicyPatchArgs =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicyPatch.new;
  final MutatingAdmissionPolicySpec =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicySpec.new;
  final MutatingAdmissionPolicySpecArgs =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicySpec.new;
  final MutatingAdmissionPolicySpecPatch =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicySpecPatch.new;
  final MutatingAdmissionPolicySpecPatchArgs =
      module_admissionregistration_k8s_io.MutatingAdmissionPolicySpecPatch.new;
  final MutatingWebhook =
      module_admissionregistration_k8s_io.MutatingWebhook.new;
  final MutatingWebhookArgs =
      module_admissionregistration_k8s_io.MutatingWebhook.new;
  final MutatingWebhookConfiguration =
      module_admissionregistration_k8s_io.MutatingWebhookConfiguration.new;
  final MutatingWebhookConfigurationArgs =
      module_admissionregistration_k8s_io.MutatingWebhookConfiguration.new;
  final MutatingWebhookConfigurationList =
      module_admissionregistration_k8s_io.MutatingWebhookConfigurationList.new;
  final MutatingWebhookConfigurationListArgs =
      module_admissionregistration_k8s_io.MutatingWebhookConfigurationList.new;
  final MutatingWebhookConfigurationPatch =
      module_admissionregistration_k8s_io.MutatingWebhookConfigurationPatch.new;
  final MutatingWebhookConfigurationPatchArgs =
      module_admissionregistration_k8s_io.MutatingWebhookConfigurationPatch.new;
  final MutatingWebhookPatch =
      module_admissionregistration_k8s_io.MutatingWebhookPatch.new;
  final MutatingWebhookPatchArgs =
      module_admissionregistration_k8s_io.MutatingWebhookPatch.new;
  final Mutation = module_admissionregistration_k8s_io.Mutation.new;
  final MutationArgs = module_admissionregistration_k8s_io.Mutation.new;
  final MutationPatch = module_admissionregistration_k8s_io.MutationPatch.new;
  final MutationPatchArgs =
      module_admissionregistration_k8s_io.MutationPatch.new;
  final NamedRuleWithOperations =
      module_admissionregistration_k8s_io.NamedRuleWithOperations.new;
  final NamedRuleWithOperationsArgs =
      module_admissionregistration_k8s_io.NamedRuleWithOperations.new;
  final NamedRuleWithOperationsPatch =
      module_admissionregistration_k8s_io.NamedRuleWithOperationsPatch.new;
  final NamedRuleWithOperationsPatchArgs =
      module_admissionregistration_k8s_io.NamedRuleWithOperationsPatch.new;
  final ParamKind = module_admissionregistration_k8s_io.ParamKind.new;
  final ParamKindArgs = module_admissionregistration_k8s_io.ParamKind.new;
  final ParamKindPatch = module_admissionregistration_k8s_io.ParamKindPatch.new;
  final ParamKindPatchArgs =
      module_admissionregistration_k8s_io.ParamKindPatch.new;
  final ParamRef = module_admissionregistration_k8s_io.ParamRef.new;
  final ParamRefArgs = module_admissionregistration_k8s_io.ParamRef.new;
  final ParamRefPatch = module_admissionregistration_k8s_io.ParamRefPatch.new;
  final ParamRefPatchArgs =
      module_admissionregistration_k8s_io.ParamRefPatch.new;
  final RuleWithOperations =
      module_admissionregistration_k8s_io.RuleWithOperations.new;
  final RuleWithOperationsArgs =
      module_admissionregistration_k8s_io.RuleWithOperations.new;
  final RuleWithOperationsPatch =
      module_admissionregistration_k8s_io.RuleWithOperationsPatch.new;
  final RuleWithOperationsPatchArgs =
      module_admissionregistration_k8s_io.RuleWithOperationsPatch.new;
  final ServiceReference =
      module_admissionregistration_k8s_io.ServiceReference.new;
  final ServiceReferenceArgs =
      module_admissionregistration_k8s_io.ServiceReference.new;
  final ServiceReferencePatch =
      module_admissionregistration_k8s_io.ServiceReferencePatch.new;
  final ServiceReferencePatchArgs =
      module_admissionregistration_k8s_io.ServiceReferencePatch.new;
  final TypeChecking = module_admissionregistration_k8s_io.TypeChecking.new;
  final TypeCheckingArgs = module_admissionregistration_k8s_io.TypeChecking.new;
  final TypeCheckingPatch =
      module_admissionregistration_k8s_io.TypeCheckingPatch.new;
  final TypeCheckingPatchArgs =
      module_admissionregistration_k8s_io.TypeCheckingPatch.new;
  final ValidatingAdmissionPolicy =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicy.new;
  final ValidatingAdmissionPolicyArgs =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicy.new;
  final ValidatingAdmissionPolicyBinding =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicyBinding.new;
  final ValidatingAdmissionPolicyBindingArgs =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicyBinding.new;
  final ValidatingAdmissionPolicyBindingList =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyBindingList
          .new;
  final ValidatingAdmissionPolicyBindingListArgs =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyBindingList
          .new;
  final ValidatingAdmissionPolicyBindingPatch =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyBindingPatch
          .new;
  final ValidatingAdmissionPolicyBindingPatchArgs =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyBindingPatch
          .new;
  final ValidatingAdmissionPolicyBindingSpec =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyBindingSpec
          .new;
  final ValidatingAdmissionPolicyBindingSpecArgs =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyBindingSpec
          .new;
  final ValidatingAdmissionPolicyBindingSpecPatch =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyBindingSpecPatch
          .new;
  final ValidatingAdmissionPolicyBindingSpecPatchArgs =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyBindingSpecPatch
          .new;
  final ValidatingAdmissionPolicyList =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicyList.new;
  final ValidatingAdmissionPolicyListArgs =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicyList.new;
  final ValidatingAdmissionPolicyPatch =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicyPatch.new;
  final ValidatingAdmissionPolicyPatchArgs =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicyPatch.new;
  final ValidatingAdmissionPolicySpec =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicySpec.new;
  final ValidatingAdmissionPolicySpecArgs =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicySpec.new;
  final ValidatingAdmissionPolicySpecPatch = module_admissionregistration_k8s_io
      .ValidatingAdmissionPolicySpecPatch
      .new;
  final ValidatingAdmissionPolicySpecPatchArgs =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicySpecPatch
          .new;
  final ValidatingAdmissionPolicyStatus =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicyStatus.new;
  final ValidatingAdmissionPolicyStatusArgs =
      module_admissionregistration_k8s_io.ValidatingAdmissionPolicyStatus.new;
  final ValidatingAdmissionPolicyStatusPatch =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyStatusPatch
          .new;
  final ValidatingAdmissionPolicyStatusPatchArgs =
      module_admissionregistration_k8s_io
          .ValidatingAdmissionPolicyStatusPatch
          .new;
  final ValidatingWebhook =
      module_admissionregistration_k8s_io.ValidatingWebhook.new;
  final ValidatingWebhookArgs =
      module_admissionregistration_k8s_io.ValidatingWebhook.new;
  final ValidatingWebhookConfiguration =
      module_admissionregistration_k8s_io.ValidatingWebhookConfiguration.new;
  final ValidatingWebhookConfigurationArgs =
      module_admissionregistration_k8s_io.ValidatingWebhookConfiguration.new;
  final ValidatingWebhookConfigurationList = module_admissionregistration_k8s_io
      .ValidatingWebhookConfigurationList
      .new;
  final ValidatingWebhookConfigurationListArgs =
      module_admissionregistration_k8s_io
          .ValidatingWebhookConfigurationList
          .new;
  final ValidatingWebhookConfigurationPatch =
      module_admissionregistration_k8s_io
          .ValidatingWebhookConfigurationPatch
          .new;
  final ValidatingWebhookConfigurationPatchArgs =
      module_admissionregistration_k8s_io
          .ValidatingWebhookConfigurationPatch
          .new;
  final ValidatingWebhookPatch =
      module_admissionregistration_k8s_io.ValidatingWebhookPatch.new;
  final ValidatingWebhookPatchArgs =
      module_admissionregistration_k8s_io.ValidatingWebhookPatch.new;
  final Validation = module_admissionregistration_k8s_io.Validation.new;
  final ValidationArgs = module_admissionregistration_k8s_io.Validation.new;
  final ValidationPatch =
      module_admissionregistration_k8s_io.ValidationPatch.new;
  final ValidationPatchArgs =
      module_admissionregistration_k8s_io.ValidationPatch.new;
  final Variable = module_admissionregistration_k8s_io.Variable.new;
  final VariableArgs = module_admissionregistration_k8s_io.Variable.new;
  final VariablePatch = module_admissionregistration_k8s_io.VariablePatch.new;
  final VariablePatchArgs =
      module_admissionregistration_k8s_io.VariablePatch.new;
  final WebhookClientConfig =
      module_admissionregistration_k8s_io.WebhookClientConfig.new;
  final WebhookClientConfigArgs =
      module_admissionregistration_k8s_io.WebhookClientConfig.new;
  final WebhookClientConfigPatch =
      module_admissionregistration_k8s_io.WebhookClientConfigPatch.new;
  final WebhookClientConfigPatchArgs =
      module_admissionregistration_k8s_io.WebhookClientConfigPatch.new;
}

class _ApiextensionsK8sIoModuleNamespace {
  _ApiextensionsK8sIoModuleNamespace();
  final CustomResourceArgs = module_apiextensions_k8s_io.CustomResourceArgs.new;
  final CustomResourceColumnDefinition =
      module_apiextensions_k8s_io.CustomResourceColumnDefinition.new;
  final CustomResourceColumnDefinitionArgs =
      module_apiextensions_k8s_io.CustomResourceColumnDefinition.new;
  final CustomResourceColumnDefinitionPatch =
      module_apiextensions_k8s_io.CustomResourceColumnDefinitionPatch.new;
  final CustomResourceColumnDefinitionPatchArgs =
      module_apiextensions_k8s_io.CustomResourceColumnDefinitionPatch.new;
  final CustomResourceConversion =
      module_apiextensions_k8s_io.CustomResourceConversion.new;
  final CustomResourceConversionArgs =
      module_apiextensions_k8s_io.CustomResourceConversion.new;
  final CustomResourceConversionPatch =
      module_apiextensions_k8s_io.CustomResourceConversionPatch.new;
  final CustomResourceConversionPatchArgs =
      module_apiextensions_k8s_io.CustomResourceConversionPatch.new;
  final CustomResourceDefinition =
      module_apiextensions_k8s_io.CustomResourceDefinition.new;
  final CustomResourceDefinitionArgs =
      module_apiextensions_k8s_io.CustomResourceDefinition.new;
  final CustomResourceDefinitionCondition =
      module_apiextensions_k8s_io.CustomResourceDefinitionCondition.new;
  final CustomResourceDefinitionConditionArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionCondition.new;
  final CustomResourceDefinitionConditionPatch =
      module_apiextensions_k8s_io.CustomResourceDefinitionConditionPatch.new;
  final CustomResourceDefinitionConditionPatchArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionConditionPatch.new;
  final CustomResourceDefinitionList =
      module_apiextensions_k8s_io.CustomResourceDefinitionList.new;
  final CustomResourceDefinitionListArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionList.new;
  final CustomResourceDefinitionNames =
      module_apiextensions_k8s_io.CustomResourceDefinitionNames.new;
  final CustomResourceDefinitionNamesArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionNames.new;
  final CustomResourceDefinitionNamesPatch =
      module_apiextensions_k8s_io.CustomResourceDefinitionNamesPatch.new;
  final CustomResourceDefinitionNamesPatchArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionNamesPatch.new;
  final CustomResourceDefinitionPatch =
      module_apiextensions_k8s_io.CustomResourceDefinitionPatch.new;
  final CustomResourceDefinitionPatchArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionPatch.new;
  final CustomResourceDefinitionSpec =
      module_apiextensions_k8s_io.CustomResourceDefinitionSpec.new;
  final CustomResourceDefinitionSpecArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionSpec.new;
  final CustomResourceDefinitionSpecPatch =
      module_apiextensions_k8s_io.CustomResourceDefinitionSpecPatch.new;
  final CustomResourceDefinitionSpecPatchArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionSpecPatch.new;
  final CustomResourceDefinitionStatus =
      module_apiextensions_k8s_io.CustomResourceDefinitionStatus.new;
  final CustomResourceDefinitionStatusArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionStatus.new;
  final CustomResourceDefinitionStatusPatch =
      module_apiextensions_k8s_io.CustomResourceDefinitionStatusPatch.new;
  final CustomResourceDefinitionStatusPatchArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionStatusPatch.new;
  final CustomResourceDefinitionVersion =
      module_apiextensions_k8s_io.CustomResourceDefinitionVersion.new;
  final CustomResourceDefinitionVersionArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionVersion.new;
  final CustomResourceDefinitionVersionPatch =
      module_apiextensions_k8s_io.CustomResourceDefinitionVersionPatch.new;
  final CustomResourceDefinitionVersionPatchArgs =
      module_apiextensions_k8s_io.CustomResourceDefinitionVersionPatch.new;
  final CustomResourcePatch =
      module_apiextensions_k8s_io.CustomResourcePatch.new;
  final CustomResourcePatchArgs =
      module_apiextensions_k8s_io.CustomResourcePatchArgs.new;
  final CustomResourceSubresourceScale =
      module_apiextensions_k8s_io.CustomResourceSubresourceScale.new;
  final CustomResourceSubresourceScaleArgs =
      module_apiextensions_k8s_io.CustomResourceSubresourceScale.new;
  final CustomResourceSubresourceScalePatch =
      module_apiextensions_k8s_io.CustomResourceSubresourceScalePatch.new;
  final CustomResourceSubresourceScalePatchArgs =
      module_apiextensions_k8s_io.CustomResourceSubresourceScalePatch.new;
  final CustomResourceSubresources =
      module_apiextensions_k8s_io.CustomResourceSubresources.new;
  final CustomResourceSubresourcesArgs =
      module_apiextensions_k8s_io.CustomResourceSubresources.new;
  final CustomResourceSubresourcesPatch =
      module_apiextensions_k8s_io.CustomResourceSubresourcesPatch.new;
  final CustomResourceSubresourcesPatchArgs =
      module_apiextensions_k8s_io.CustomResourceSubresourcesPatch.new;
  final CustomResourceType = module_apiextensions_k8s_io.CustomResourceType.new;
  final CustomResourceValidation =
      module_apiextensions_k8s_io.CustomResourceValidation.new;
  final CustomResourceValidationArgs =
      module_apiextensions_k8s_io.CustomResourceValidation.new;
  final CustomResourceValidationPatch =
      module_apiextensions_k8s_io.CustomResourceValidationPatch.new;
  final CustomResourceValidationPatchArgs =
      module_apiextensions_k8s_io.CustomResourceValidationPatch.new;
  final ExternalDocumentation =
      module_apiextensions_k8s_io.ExternalDocumentation.new;
  final ExternalDocumentationArgs =
      module_apiextensions_k8s_io.ExternalDocumentation.new;
  final ExternalDocumentationPatch =
      module_apiextensions_k8s_io.ExternalDocumentationPatch.new;
  final ExternalDocumentationPatchArgs =
      module_apiextensions_k8s_io.ExternalDocumentationPatch.new;
  final JSONSchemaProps = module_apiextensions_k8s_io.JSONSchemaProps.new;
  final JSONSchemaPropsArgs = module_apiextensions_k8s_io.JSONSchemaProps.new;
  final JSONSchemaPropsPatch =
      module_apiextensions_k8s_io.JSONSchemaPropsPatch.new;
  final JSONSchemaPropsPatchArgs =
      module_apiextensions_k8s_io.JSONSchemaPropsPatch.new;
  final SelectableField = module_apiextensions_k8s_io.SelectableField.new;
  final SelectableFieldArgs = module_apiextensions_k8s_io.SelectableField.new;
  final SelectableFieldPatch =
      module_apiextensions_k8s_io.SelectableFieldPatch.new;
  final SelectableFieldPatchArgs =
      module_apiextensions_k8s_io.SelectableFieldPatch.new;
  final ServiceReference = module_apiextensions_k8s_io.ServiceReference.new;
  final ServiceReferenceArgs = module_apiextensions_k8s_io.ServiceReference.new;
  final ServiceReferencePatch =
      module_apiextensions_k8s_io.ServiceReferencePatch.new;
  final ServiceReferencePatchArgs =
      module_apiextensions_k8s_io.ServiceReferencePatch.new;
  final ValidationRule = module_apiextensions_k8s_io.ValidationRule.new;
  final ValidationRuleArgs = module_apiextensions_k8s_io.ValidationRule.new;
  final ValidationRulePatch =
      module_apiextensions_k8s_io.ValidationRulePatch.new;
  final ValidationRulePatchArgs =
      module_apiextensions_k8s_io.ValidationRulePatch.new;
  final WebhookClientConfig =
      module_apiextensions_k8s_io.WebhookClientConfig.new;
  final WebhookClientConfigArgs =
      module_apiextensions_k8s_io.WebhookClientConfig.new;
  final WebhookClientConfigPatch =
      module_apiextensions_k8s_io.WebhookClientConfigPatch.new;
  final WebhookClientConfigPatchArgs =
      module_apiextensions_k8s_io.WebhookClientConfigPatch.new;
  final WebhookConversion = module_apiextensions_k8s_io.WebhookConversion.new;
  final WebhookConversionArgs =
      module_apiextensions_k8s_io.WebhookConversion.new;
  final WebhookConversionPatch =
      module_apiextensions_k8s_io.WebhookConversionPatch.new;
  final WebhookConversionPatchArgs =
      module_apiextensions_k8s_io.WebhookConversionPatch.new;
}

class _ApiregistrationK8sIoModuleNamespace {
  _ApiregistrationK8sIoModuleNamespace();
  final APIService = module_apiregistration_k8s_io.APIService.new;
  final APIServiceArgs = module_apiregistration_k8s_io.APIService.new;
  final APIServiceCondition =
      module_apiregistration_k8s_io.APIServiceCondition.new;
  final APIServiceConditionArgs =
      module_apiregistration_k8s_io.APIServiceCondition.new;
  final APIServiceConditionPatch =
      module_apiregistration_k8s_io.APIServiceConditionPatch.new;
  final APIServiceConditionPatchArgs =
      module_apiregistration_k8s_io.APIServiceConditionPatch.new;
  final APIServiceList = module_apiregistration_k8s_io.APIServiceList.new;
  final APIServiceListArgs = module_apiregistration_k8s_io.APIServiceList.new;
  final APIServicePatch = module_apiregistration_k8s_io.APIServicePatch.new;
  final APIServicePatchArgs = module_apiregistration_k8s_io.APIServicePatch.new;
  final APIServiceSpec = module_apiregistration_k8s_io.APIServiceSpec.new;
  final APIServiceSpecArgs = module_apiregistration_k8s_io.APIServiceSpec.new;
  final APIServiceSpecPatch =
      module_apiregistration_k8s_io.APIServiceSpecPatch.new;
  final APIServiceSpecPatchArgs =
      module_apiregistration_k8s_io.APIServiceSpecPatch.new;
  final APIServiceStatus = module_apiregistration_k8s_io.APIServiceStatus.new;
  final APIServiceStatusArgs =
      module_apiregistration_k8s_io.APIServiceStatus.new;
  final APIServiceStatusPatch =
      module_apiregistration_k8s_io.APIServiceStatusPatch.new;
  final APIServiceStatusPatchArgs =
      module_apiregistration_k8s_io.APIServiceStatusPatch.new;
  final ServiceReference = module_apiregistration_k8s_io.ServiceReference.new;
  final ServiceReferenceArgs =
      module_apiregistration_k8s_io.ServiceReference.new;
  final ServiceReferencePatch =
      module_apiregistration_k8s_io.ServiceReferencePatch.new;
  final ServiceReferencePatchArgs =
      module_apiregistration_k8s_io.ServiceReferencePatch.new;
}

class _AppsModuleNamespace {
  _AppsModuleNamespace();
  final ControllerRevision = module_apps.ControllerRevision.new;
  final ControllerRevisionArgs = module_apps.ControllerRevision.new;
  final ControllerRevisionList = module_apps.ControllerRevisionList.new;
  final ControllerRevisionListArgs = module_apps.ControllerRevisionList.new;
  final ControllerRevisionPatch = module_apps.ControllerRevisionPatch.new;
  final ControllerRevisionPatchArgs = module_apps.ControllerRevisionPatch.new;
  final DaemonSet = module_apps.DaemonSet.new;
  final DaemonSetArgs = module_apps.DaemonSet.new;
  final DaemonSetCondition = module_apps.DaemonSetCondition.new;
  final DaemonSetConditionArgs = module_apps.DaemonSetCondition.new;
  final DaemonSetConditionPatch = module_apps.DaemonSetConditionPatch.new;
  final DaemonSetConditionPatchArgs = module_apps.DaemonSetConditionPatch.new;
  final DaemonSetList = module_apps.DaemonSetList.new;
  final DaemonSetListArgs = module_apps.DaemonSetList.new;
  final DaemonSetPatch = module_apps.DaemonSetPatch.new;
  final DaemonSetPatchArgs = module_apps.DaemonSetPatch.new;
  final DaemonSetSpec = module_apps.DaemonSetSpec.new;
  final DaemonSetSpecArgs = module_apps.DaemonSetSpec.new;
  final DaemonSetSpecPatch = module_apps.DaemonSetSpecPatch.new;
  final DaemonSetSpecPatchArgs = module_apps.DaemonSetSpecPatch.new;
  final DaemonSetStatus = module_apps.DaemonSetStatus.new;
  final DaemonSetStatusArgs = module_apps.DaemonSetStatus.new;
  final DaemonSetStatusPatch = module_apps.DaemonSetStatusPatch.new;
  final DaemonSetStatusPatchArgs = module_apps.DaemonSetStatusPatch.new;
  final DaemonSetUpdateStrategy = module_apps.DaemonSetUpdateStrategy.new;
  final DaemonSetUpdateStrategyArgs = module_apps.DaemonSetUpdateStrategy.new;
  final DaemonSetUpdateStrategyPatch =
      module_apps.DaemonSetUpdateStrategyPatch.new;
  final DaemonSetUpdateStrategyPatchArgs =
      module_apps.DaemonSetUpdateStrategyPatch.new;
  final DeploymentArgs = module_apps.DeploymentAppsV1beta1Args.new;
  final DeploymentCondition = module_apps.DeploymentCondition.new;
  final DeploymentConditionArgs = module_apps.DeploymentCondition.new;
  final DeploymentConditionPatch = module_apps.DeploymentConditionPatch.new;
  final DeploymentConditionPatchArgs = module_apps.DeploymentConditionPatch.new;
  final DeploymentList = module_apps.DeploymentList.new;
  final DeploymentListArgs = module_apps.DeploymentList.new;
  final DeploymentPatch = module_apps.DeploymentPatch.new;
  final DeploymentPatchArgs = module_apps.DeploymentPatch.new;
  final DeploymentRollback = module_apps.DeploymentRollback.new;
  final DeploymentRollbackArgs = module_apps.DeploymentRollback.new;
  final DeploymentRollbackPatch = module_apps.DeploymentRollbackPatch.new;
  final DeploymentRollbackPatchArgs = module_apps.DeploymentRollbackPatch.new;
  final DeploymentSpec = module_apps.DeploymentSpec.new;
  final DeploymentSpecArgs = module_apps.DeploymentSpec.new;
  final DeploymentSpecPatch = module_apps.DeploymentSpecPatch.new;
  final DeploymentSpecPatchArgs = module_apps.DeploymentSpecPatch.new;
  final DeploymentStatus = module_apps.DeploymentStatus.new;
  final DeploymentStatusArgs = module_apps.DeploymentStatus.new;
  final DeploymentStatusPatch = module_apps.DeploymentStatusPatch.new;
  final DeploymentStatusPatchArgs = module_apps.DeploymentStatusPatch.new;
  final DeploymentStrategy = module_apps.DeploymentStrategy.new;
  final DeploymentStrategyArgs = module_apps.DeploymentStrategy.new;
  final DeploymentStrategyPatch = module_apps.DeploymentStrategyPatch.new;
  final DeploymentStrategyPatchArgs = module_apps.DeploymentStrategyPatch.new;
  final DeploymentType = module_apps.DeploymentAppsV1beta1.new;
  final DeploymentTypeArgs = module_apps.DeploymentAppsV1beta1.new;
  final ReplicaSet = module_apps.ReplicaSet.new;
  final ReplicaSetArgs = module_apps.ReplicaSet.new;
  final ReplicaSetCondition = module_apps.ReplicaSetCondition.new;
  final ReplicaSetConditionArgs = module_apps.ReplicaSetCondition.new;
  final ReplicaSetConditionPatch = module_apps.ReplicaSetConditionPatch.new;
  final ReplicaSetConditionPatchArgs = module_apps.ReplicaSetConditionPatch.new;
  final ReplicaSetList = module_apps.ReplicaSetList.new;
  final ReplicaSetListArgs = module_apps.ReplicaSetList.new;
  final ReplicaSetPatch = module_apps.ReplicaSetPatch.new;
  final ReplicaSetPatchArgs = module_apps.ReplicaSetPatch.new;
  final ReplicaSetSpec = module_apps.ReplicaSetSpec.new;
  final ReplicaSetSpecArgs = module_apps.ReplicaSetSpec.new;
  final ReplicaSetSpecPatch = module_apps.ReplicaSetSpecPatch.new;
  final ReplicaSetSpecPatchArgs = module_apps.ReplicaSetSpecPatch.new;
  final ReplicaSetStatus = module_apps.ReplicaSetStatus.new;
  final ReplicaSetStatusArgs = module_apps.ReplicaSetStatus.new;
  final ReplicaSetStatusPatch = module_apps.ReplicaSetStatusPatch.new;
  final ReplicaSetStatusPatchArgs = module_apps.ReplicaSetStatusPatch.new;
  final RollbackConfig = module_apps.RollbackConfig.new;
  final RollbackConfigArgs = module_apps.RollbackConfig.new;
  final RollbackConfigPatch = module_apps.RollbackConfigPatch.new;
  final RollbackConfigPatchArgs = module_apps.RollbackConfigPatch.new;
  final RollingUpdateDaemonSet = module_apps.RollingUpdateDaemonSet.new;
  final RollingUpdateDaemonSetArgs = module_apps.RollingUpdateDaemonSet.new;
  final RollingUpdateDaemonSetPatch =
      module_apps.RollingUpdateDaemonSetPatch.new;
  final RollingUpdateDaemonSetPatchArgs =
      module_apps.RollingUpdateDaemonSetPatch.new;
  final RollingUpdateDeployment = module_apps.RollingUpdateDeployment.new;
  final RollingUpdateDeploymentArgs = module_apps.RollingUpdateDeployment.new;
  final RollingUpdateDeploymentPatch =
      module_apps.RollingUpdateDeploymentPatch.new;
  final RollingUpdateDeploymentPatchArgs =
      module_apps.RollingUpdateDeploymentPatch.new;
  final RollingUpdateStatefulSetStrategy =
      module_apps.RollingUpdateStatefulSetStrategy.new;
  final RollingUpdateStatefulSetStrategyArgs =
      module_apps.RollingUpdateStatefulSetStrategy.new;
  final RollingUpdateStatefulSetStrategyPatch =
      module_apps.RollingUpdateStatefulSetStrategyPatch.new;
  final RollingUpdateStatefulSetStrategyPatchArgs =
      module_apps.RollingUpdateStatefulSetStrategyPatch.new;
  final Scale = module_apps.Scale.new;
  final ScaleArgs = module_apps.Scale.new;
  final ScalePatch = module_apps.ScalePatch.new;
  final ScalePatchArgs = module_apps.ScalePatch.new;
  final ScaleSpec = module_apps.ScaleSpec.new;
  final ScaleSpecArgs = module_apps.ScaleSpec.new;
  final ScaleSpecPatch = module_apps.ScaleSpecPatch.new;
  final ScaleSpecPatchArgs = module_apps.ScaleSpecPatch.new;
  final ScaleStatus = module_apps.ScaleStatus.new;
  final ScaleStatusArgs = module_apps.ScaleStatus.new;
  final ScaleStatusPatch = module_apps.ScaleStatusPatch.new;
  final ScaleStatusPatchArgs = module_apps.ScaleStatusPatch.new;
  final StatefulSet = module_apps.StatefulSet.new;
  final StatefulSetArgs = module_apps.StatefulSet.new;
  final StatefulSetCondition = module_apps.StatefulSetCondition.new;
  final StatefulSetConditionArgs = module_apps.StatefulSetCondition.new;
  final StatefulSetConditionPatch = module_apps.StatefulSetConditionPatch.new;
  final StatefulSetConditionPatchArgs =
      module_apps.StatefulSetConditionPatch.new;
  final StatefulSetList = module_apps.StatefulSetList.new;
  final StatefulSetListArgs = module_apps.StatefulSetList.new;
  final StatefulSetOrdinals = module_apps.StatefulSetOrdinals.new;
  final StatefulSetOrdinalsArgs = module_apps.StatefulSetOrdinals.new;
  final StatefulSetOrdinalsPatch = module_apps.StatefulSetOrdinalsPatch.new;
  final StatefulSetOrdinalsPatchArgs = module_apps.StatefulSetOrdinalsPatch.new;
  final StatefulSetPatch = module_apps.StatefulSetPatch.new;
  final StatefulSetPatchArgs = module_apps.StatefulSetPatch.new;
  final StatefulSetPersistentVolumeClaimRetentionPolicy =
      module_apps.StatefulSetPersistentVolumeClaimRetentionPolicy.new;
  final StatefulSetPersistentVolumeClaimRetentionPolicyArgs =
      module_apps.StatefulSetPersistentVolumeClaimRetentionPolicy.new;
  final StatefulSetPersistentVolumeClaimRetentionPolicyPatch =
      module_apps.StatefulSetPersistentVolumeClaimRetentionPolicyPatch.new;
  final StatefulSetPersistentVolumeClaimRetentionPolicyPatchArgs =
      module_apps.StatefulSetPersistentVolumeClaimRetentionPolicyPatch.new;
  final StatefulSetSpec = module_apps.StatefulSetSpec.new;
  final StatefulSetSpecArgs = module_apps.StatefulSetSpec.new;
  final StatefulSetSpecPatch = module_apps.StatefulSetSpecPatch.new;
  final StatefulSetSpecPatchArgs = module_apps.StatefulSetSpecPatch.new;
  final StatefulSetStatus = module_apps.StatefulSetStatus.new;
  final StatefulSetStatusArgs = module_apps.StatefulSetStatus.new;
  final StatefulSetStatusPatch = module_apps.StatefulSetStatusPatch.new;
  final StatefulSetStatusPatchArgs = module_apps.StatefulSetStatusPatch.new;
  final StatefulSetUpdateStrategy = module_apps.StatefulSetUpdateStrategy.new;
  final StatefulSetUpdateStrategyArgs =
      module_apps.StatefulSetUpdateStrategy.new;
  final StatefulSetUpdateStrategyPatch =
      module_apps.StatefulSetUpdateStrategyPatch.new;
  final StatefulSetUpdateStrategyPatchArgs =
      module_apps.StatefulSetUpdateStrategyPatch.new;
}

class _AuditregistrationK8sIoModuleNamespace {
  _AuditregistrationK8sIoModuleNamespace();
  final AuditSink = module_auditregistration_k8s_io.AuditSink.new;
  final AuditSinkArgs = module_auditregistration_k8s_io.AuditSink.new;
  final AuditSinkList = module_auditregistration_k8s_io.AuditSinkList.new;
  final AuditSinkListArgs = module_auditregistration_k8s_io.AuditSinkList.new;
  final AuditSinkPatch = module_auditregistration_k8s_io.AuditSinkPatch.new;
  final AuditSinkPatchArgs = module_auditregistration_k8s_io.AuditSinkPatch.new;
  final AuditSinkSpec = module_auditregistration_k8s_io.AuditSinkSpec.new;
  final AuditSinkSpecArgs = module_auditregistration_k8s_io.AuditSinkSpec.new;
  final AuditSinkSpecPatch =
      module_auditregistration_k8s_io.AuditSinkSpecPatch.new;
  final AuditSinkSpecPatchArgs =
      module_auditregistration_k8s_io.AuditSinkSpecPatch.new;
  final Policy = module_auditregistration_k8s_io.Policy.new;
  final PolicyArgs = module_auditregistration_k8s_io.Policy.new;
  final PolicyPatch = module_auditregistration_k8s_io.PolicyPatch.new;
  final PolicyPatchArgs = module_auditregistration_k8s_io.PolicyPatch.new;
  final ServiceReference = module_auditregistration_k8s_io.ServiceReference.new;
  final ServiceReferenceArgs =
      module_auditregistration_k8s_io.ServiceReference.new;
  final ServiceReferencePatch =
      module_auditregistration_k8s_io.ServiceReferencePatch.new;
  final ServiceReferencePatchArgs =
      module_auditregistration_k8s_io.ServiceReferencePatch.new;
  final Webhook = module_auditregistration_k8s_io.Webhook.new;
  final WebhookArgs = module_auditregistration_k8s_io.Webhook.new;
  final WebhookClientConfig =
      module_auditregistration_k8s_io.WebhookClientConfig.new;
  final WebhookClientConfigArgs =
      module_auditregistration_k8s_io.WebhookClientConfig.new;
  final WebhookClientConfigPatch =
      module_auditregistration_k8s_io.WebhookClientConfigPatch.new;
  final WebhookClientConfigPatchArgs =
      module_auditregistration_k8s_io.WebhookClientConfigPatch.new;
  final WebhookPatch = module_auditregistration_k8s_io.WebhookPatch.new;
  final WebhookPatchArgs = module_auditregistration_k8s_io.WebhookPatch.new;
  final WebhookThrottleConfig =
      module_auditregistration_k8s_io.WebhookThrottleConfig.new;
  final WebhookThrottleConfigArgs =
      module_auditregistration_k8s_io.WebhookThrottleConfig.new;
  final WebhookThrottleConfigPatch =
      module_auditregistration_k8s_io.WebhookThrottleConfigPatch.new;
  final WebhookThrottleConfigPatchArgs =
      module_auditregistration_k8s_io.WebhookThrottleConfigPatch.new;
}

class _AuthenticationK8sIoModuleNamespace {
  _AuthenticationK8sIoModuleNamespace();
  final BoundObjectReference =
      module_authentication_k8s_io.BoundObjectReference.new;
  final BoundObjectReferenceArgs =
      module_authentication_k8s_io.BoundObjectReference.new;
  final BoundObjectReferencePatch =
      module_authentication_k8s_io.BoundObjectReferencePatch.new;
  final BoundObjectReferencePatchArgs =
      module_authentication_k8s_io.BoundObjectReferencePatch.new;
  final SelfSubjectReview = module_authentication_k8s_io.SelfSubjectReview.new;
  final SelfSubjectReviewArgs =
      module_authentication_k8s_io.SelfSubjectReview.new;
  final SelfSubjectReviewPatch =
      module_authentication_k8s_io.SelfSubjectReviewPatch.new;
  final SelfSubjectReviewPatchArgs =
      module_authentication_k8s_io.SelfSubjectReviewPatch.new;
  final SelfSubjectReviewStatus =
      module_authentication_k8s_io.SelfSubjectReviewStatus.new;
  final SelfSubjectReviewStatusArgs =
      module_authentication_k8s_io.SelfSubjectReviewStatus.new;
  final SelfSubjectReviewStatusPatch =
      module_authentication_k8s_io.SelfSubjectReviewStatusPatch.new;
  final SelfSubjectReviewStatusPatchArgs =
      module_authentication_k8s_io.SelfSubjectReviewStatusPatch.new;
  final TokenRequest = module_authentication_k8s_io.TokenRequest.new;
  final TokenRequestArgs = module_authentication_k8s_io.TokenRequest.new;
  final TokenRequestPatch = module_authentication_k8s_io.TokenRequestPatch.new;
  final TokenRequestPatchArgs =
      module_authentication_k8s_io.TokenRequestPatch.new;
  final TokenRequestSpec = module_authentication_k8s_io.TokenRequestSpec.new;
  final TokenRequestSpecArgs =
      module_authentication_k8s_io.TokenRequestSpec.new;
  final TokenRequestSpecPatch =
      module_authentication_k8s_io.TokenRequestSpecPatch.new;
  final TokenRequestSpecPatchArgs =
      module_authentication_k8s_io.TokenRequestSpecPatch.new;
  final TokenRequestStatus =
      module_authentication_k8s_io.TokenRequestStatus.new;
  final TokenRequestStatusArgs =
      module_authentication_k8s_io.TokenRequestStatus.new;
  final TokenRequestStatusPatch =
      module_authentication_k8s_io.TokenRequestStatusPatch.new;
  final TokenRequestStatusPatchArgs =
      module_authentication_k8s_io.TokenRequestStatusPatch.new;
  final TokenReview = module_authentication_k8s_io.TokenReview.new;
  final TokenReviewArgs = module_authentication_k8s_io.TokenReview.new;
  final TokenReviewPatch = module_authentication_k8s_io.TokenReviewPatch.new;
  final TokenReviewPatchArgs =
      module_authentication_k8s_io.TokenReviewPatch.new;
  final TokenReviewSpec = module_authentication_k8s_io.TokenReviewSpec.new;
  final TokenReviewSpecArgs = module_authentication_k8s_io.TokenReviewSpec.new;
  final TokenReviewSpecPatch =
      module_authentication_k8s_io.TokenReviewSpecPatch.new;
  final TokenReviewSpecPatchArgs =
      module_authentication_k8s_io.TokenReviewSpecPatch.new;
  final TokenReviewStatus = module_authentication_k8s_io.TokenReviewStatus.new;
  final TokenReviewStatusArgs =
      module_authentication_k8s_io.TokenReviewStatus.new;
  final TokenReviewStatusPatch =
      module_authentication_k8s_io.TokenReviewStatusPatch.new;
  final TokenReviewStatusPatchArgs =
      module_authentication_k8s_io.TokenReviewStatusPatch.new;
  final UserInfo = module_authentication_k8s_io.UserInfo.new;
  final UserInfoArgs = module_authentication_k8s_io.UserInfo.new;
  final UserInfoPatch = module_authentication_k8s_io.UserInfoPatch.new;
  final UserInfoPatchArgs = module_authentication_k8s_io.UserInfoPatch.new;
}

class _AuthorizationK8sIoModuleNamespace {
  _AuthorizationK8sIoModuleNamespace();
  final FieldSelectorAttributes =
      module_authorization_k8s_io.FieldSelectorAttributes.new;
  final FieldSelectorAttributesArgs =
      module_authorization_k8s_io.FieldSelectorAttributes.new;
  final FieldSelectorAttributesPatch =
      module_authorization_k8s_io.FieldSelectorAttributesPatch.new;
  final FieldSelectorAttributesPatchArgs =
      module_authorization_k8s_io.FieldSelectorAttributesPatch.new;
  final LabelSelectorAttributes =
      module_authorization_k8s_io.LabelSelectorAttributes.new;
  final LabelSelectorAttributesArgs =
      module_authorization_k8s_io.LabelSelectorAttributes.new;
  final LabelSelectorAttributesPatch =
      module_authorization_k8s_io.LabelSelectorAttributesPatch.new;
  final LabelSelectorAttributesPatchArgs =
      module_authorization_k8s_io.LabelSelectorAttributesPatch.new;
  final LocalSubjectAccessReview =
      module_authorization_k8s_io.LocalSubjectAccessReview.new;
  final LocalSubjectAccessReviewArgs =
      module_authorization_k8s_io.LocalSubjectAccessReview.new;
  final LocalSubjectAccessReviewPatch =
      module_authorization_k8s_io.LocalSubjectAccessReviewPatch.new;
  final LocalSubjectAccessReviewPatchArgs =
      module_authorization_k8s_io.LocalSubjectAccessReviewPatch.new;
  final NonResourceAttributes =
      module_authorization_k8s_io.NonResourceAttributes.new;
  final NonResourceAttributesArgs =
      module_authorization_k8s_io.NonResourceAttributes.new;
  final NonResourceAttributesPatch =
      module_authorization_k8s_io.NonResourceAttributesPatch.new;
  final NonResourceAttributesPatchArgs =
      module_authorization_k8s_io.NonResourceAttributesPatch.new;
  final NonResourceRule = module_authorization_k8s_io.NonResourceRule.new;
  final NonResourceRuleArgs = module_authorization_k8s_io.NonResourceRule.new;
  final NonResourceRulePatch =
      module_authorization_k8s_io.NonResourceRulePatch.new;
  final NonResourceRulePatchArgs =
      module_authorization_k8s_io.NonResourceRulePatch.new;
  final ResourceAttributes = module_authorization_k8s_io.ResourceAttributes.new;
  final ResourceAttributesArgs =
      module_authorization_k8s_io.ResourceAttributes.new;
  final ResourceAttributesPatch =
      module_authorization_k8s_io.ResourceAttributesPatch.new;
  final ResourceAttributesPatchArgs =
      module_authorization_k8s_io.ResourceAttributesPatch.new;
  final ResourceRule = module_authorization_k8s_io.ResourceRule.new;
  final ResourceRuleArgs = module_authorization_k8s_io.ResourceRule.new;
  final ResourceRulePatch = module_authorization_k8s_io.ResourceRulePatch.new;
  final ResourceRulePatchArgs =
      module_authorization_k8s_io.ResourceRulePatch.new;
  final SelfSubjectAccessReview =
      module_authorization_k8s_io.SelfSubjectAccessReview.new;
  final SelfSubjectAccessReviewArgs =
      module_authorization_k8s_io.SelfSubjectAccessReview.new;
  final SelfSubjectAccessReviewPatch =
      module_authorization_k8s_io.SelfSubjectAccessReviewPatch.new;
  final SelfSubjectAccessReviewPatchArgs =
      module_authorization_k8s_io.SelfSubjectAccessReviewPatch.new;
  final SelfSubjectAccessReviewSpec =
      module_authorization_k8s_io.SelfSubjectAccessReviewSpec.new;
  final SelfSubjectAccessReviewSpecArgs =
      module_authorization_k8s_io.SelfSubjectAccessReviewSpec.new;
  final SelfSubjectAccessReviewSpecPatch =
      module_authorization_k8s_io.SelfSubjectAccessReviewSpecPatch.new;
  final SelfSubjectAccessReviewSpecPatchArgs =
      module_authorization_k8s_io.SelfSubjectAccessReviewSpecPatch.new;
  final SelfSubjectRulesReview =
      module_authorization_k8s_io.SelfSubjectRulesReview.new;
  final SelfSubjectRulesReviewArgs =
      module_authorization_k8s_io.SelfSubjectRulesReview.new;
  final SelfSubjectRulesReviewPatch =
      module_authorization_k8s_io.SelfSubjectRulesReviewPatch.new;
  final SelfSubjectRulesReviewPatchArgs =
      module_authorization_k8s_io.SelfSubjectRulesReviewPatch.new;
  final SelfSubjectRulesReviewSpec =
      module_authorization_k8s_io.SelfSubjectRulesReviewSpec.new;
  final SelfSubjectRulesReviewSpecArgs =
      module_authorization_k8s_io.SelfSubjectRulesReviewSpec.new;
  final SelfSubjectRulesReviewSpecPatch =
      module_authorization_k8s_io.SelfSubjectRulesReviewSpecPatch.new;
  final SelfSubjectRulesReviewSpecPatchArgs =
      module_authorization_k8s_io.SelfSubjectRulesReviewSpecPatch.new;
  final SubjectAccessReview =
      module_authorization_k8s_io.SubjectAccessReview.new;
  final SubjectAccessReviewArgs =
      module_authorization_k8s_io.SubjectAccessReview.new;
  final SubjectAccessReviewPatch =
      module_authorization_k8s_io.SubjectAccessReviewPatch.new;
  final SubjectAccessReviewPatchArgs =
      module_authorization_k8s_io.SubjectAccessReviewPatch.new;
  final SubjectAccessReviewSpec =
      module_authorization_k8s_io.SubjectAccessReviewSpec.new;
  final SubjectAccessReviewSpecArgs =
      module_authorization_k8s_io.SubjectAccessReviewSpec.new;
  final SubjectAccessReviewSpecPatch =
      module_authorization_k8s_io.SubjectAccessReviewSpecPatch.new;
  final SubjectAccessReviewSpecPatchArgs =
      module_authorization_k8s_io.SubjectAccessReviewSpecPatch.new;
  final SubjectAccessReviewStatus =
      module_authorization_k8s_io.SubjectAccessReviewStatus.new;
  final SubjectAccessReviewStatusArgs =
      module_authorization_k8s_io.SubjectAccessReviewStatus.new;
  final SubjectAccessReviewStatusPatch =
      module_authorization_k8s_io.SubjectAccessReviewStatusPatch.new;
  final SubjectAccessReviewStatusPatchArgs =
      module_authorization_k8s_io.SubjectAccessReviewStatusPatch.new;
  final SubjectRulesReviewStatus =
      module_authorization_k8s_io.SubjectRulesReviewStatus.new;
  final SubjectRulesReviewStatusArgs =
      module_authorization_k8s_io.SubjectRulesReviewStatus.new;
  final SubjectRulesReviewStatusPatch =
      module_authorization_k8s_io.SubjectRulesReviewStatusPatch.new;
  final SubjectRulesReviewStatusPatchArgs =
      module_authorization_k8s_io.SubjectRulesReviewStatusPatch.new;
}

class _AutoscalingModuleNamespace {
  _AutoscalingModuleNamespace();
  final ContainerResourceMetricSource =
      module_autoscaling.ContainerResourceMetricSource.new;
  final ContainerResourceMetricSourceArgs =
      module_autoscaling.ContainerResourceMetricSource.new;
  final ContainerResourceMetricSourcePatch =
      module_autoscaling.ContainerResourceMetricSourcePatch.new;
  final ContainerResourceMetricSourcePatchArgs =
      module_autoscaling.ContainerResourceMetricSourcePatch.new;
  final ContainerResourceMetricStatus =
      module_autoscaling.ContainerResourceMetricStatus.new;
  final ContainerResourceMetricStatusArgs =
      module_autoscaling.ContainerResourceMetricStatus.new;
  final ContainerResourceMetricStatusPatch =
      module_autoscaling.ContainerResourceMetricStatusPatch.new;
  final ContainerResourceMetricStatusPatchArgs =
      module_autoscaling.ContainerResourceMetricStatusPatch.new;
  final CrossVersionObjectReference =
      module_autoscaling.CrossVersionObjectReference.new;
  final CrossVersionObjectReferenceArgs =
      module_autoscaling.CrossVersionObjectReference.new;
  final CrossVersionObjectReferencePatch =
      module_autoscaling.CrossVersionObjectReferencePatch.new;
  final CrossVersionObjectReferencePatchArgs =
      module_autoscaling.CrossVersionObjectReferencePatch.new;
  final ExternalMetricSource = module_autoscaling.ExternalMetricSource.new;
  final ExternalMetricSourceArgs = module_autoscaling.ExternalMetricSource.new;
  final ExternalMetricSourcePatch =
      module_autoscaling.ExternalMetricSourcePatch.new;
  final ExternalMetricSourcePatchArgs =
      module_autoscaling.ExternalMetricSourcePatch.new;
  final ExternalMetricStatus = module_autoscaling.ExternalMetricStatus.new;
  final ExternalMetricStatusArgs = module_autoscaling.ExternalMetricStatus.new;
  final ExternalMetricStatusPatch =
      module_autoscaling.ExternalMetricStatusPatch.new;
  final ExternalMetricStatusPatchArgs =
      module_autoscaling.ExternalMetricStatusPatch.new;
  final HPAScalingPolicy = module_autoscaling.HPAScalingPolicy.new;
  final HPAScalingPolicyArgs = module_autoscaling.HPAScalingPolicy.new;
  final HPAScalingPolicyPatch = module_autoscaling.HPAScalingPolicyPatch.new;
  final HPAScalingPolicyPatchArgs =
      module_autoscaling.HPAScalingPolicyPatch.new;
  final HPAScalingRules = module_autoscaling.HPAScalingRules.new;
  final HPAScalingRulesArgs = module_autoscaling.HPAScalingRules.new;
  final HPAScalingRulesPatch = module_autoscaling.HPAScalingRulesPatch.new;
  final HPAScalingRulesPatchArgs = module_autoscaling.HPAScalingRulesPatch.new;
  final HorizontalPodAutoscaler =
      module_autoscaling.HorizontalPodAutoscaler.new;
  final HorizontalPodAutoscalerArgs =
      module_autoscaling.HorizontalPodAutoscaler.new;
  final HorizontalPodAutoscalerBehavior =
      module_autoscaling.HorizontalPodAutoscalerBehavior.new;
  final HorizontalPodAutoscalerBehaviorArgs =
      module_autoscaling.HorizontalPodAutoscalerBehavior.new;
  final HorizontalPodAutoscalerBehaviorPatch =
      module_autoscaling.HorizontalPodAutoscalerBehaviorPatch.new;
  final HorizontalPodAutoscalerBehaviorPatchArgs =
      module_autoscaling.HorizontalPodAutoscalerBehaviorPatch.new;
  final HorizontalPodAutoscalerCondition =
      module_autoscaling.HorizontalPodAutoscalerCondition.new;
  final HorizontalPodAutoscalerConditionArgs =
      module_autoscaling.HorizontalPodAutoscalerCondition.new;
  final HorizontalPodAutoscalerConditionPatch =
      module_autoscaling.HorizontalPodAutoscalerConditionPatch.new;
  final HorizontalPodAutoscalerConditionPatchArgs =
      module_autoscaling.HorizontalPodAutoscalerConditionPatch.new;
  final HorizontalPodAutoscalerList =
      module_autoscaling.HorizontalPodAutoscalerList.new;
  final HorizontalPodAutoscalerListArgs =
      module_autoscaling.HorizontalPodAutoscalerList.new;
  final HorizontalPodAutoscalerPatch =
      module_autoscaling.HorizontalPodAutoscalerPatch.new;
  final HorizontalPodAutoscalerPatchArgs =
      module_autoscaling.HorizontalPodAutoscalerPatch.new;
  final HorizontalPodAutoscalerSpec =
      module_autoscaling.HorizontalPodAutoscalerSpec.new;
  final HorizontalPodAutoscalerSpecArgs =
      module_autoscaling.HorizontalPodAutoscalerSpec.new;
  final HorizontalPodAutoscalerSpecPatch =
      module_autoscaling.HorizontalPodAutoscalerSpecPatch.new;
  final HorizontalPodAutoscalerSpecPatchArgs =
      module_autoscaling.HorizontalPodAutoscalerSpecPatch.new;
  final HorizontalPodAutoscalerStatus =
      module_autoscaling.HorizontalPodAutoscalerStatus.new;
  final HorizontalPodAutoscalerStatusArgs =
      module_autoscaling.HorizontalPodAutoscalerStatus.new;
  final HorizontalPodAutoscalerStatusPatch =
      module_autoscaling.HorizontalPodAutoscalerStatusPatch.new;
  final HorizontalPodAutoscalerStatusPatchArgs =
      module_autoscaling.HorizontalPodAutoscalerStatusPatch.new;
  final MetricIdentifier = module_autoscaling.MetricIdentifier.new;
  final MetricIdentifierArgs = module_autoscaling.MetricIdentifier.new;
  final MetricIdentifierPatch = module_autoscaling.MetricIdentifierPatch.new;
  final MetricIdentifierPatchArgs =
      module_autoscaling.MetricIdentifierPatch.new;
  final MetricSpec = module_autoscaling.MetricSpec.new;
  final MetricSpecArgs = module_autoscaling.MetricSpec.new;
  final MetricSpecPatch = module_autoscaling.MetricSpecPatch.new;
  final MetricSpecPatchArgs = module_autoscaling.MetricSpecPatch.new;
  final MetricStatus = module_autoscaling.MetricStatus.new;
  final MetricStatusArgs = module_autoscaling.MetricStatus.new;
  final MetricStatusPatch = module_autoscaling.MetricStatusPatch.new;
  final MetricStatusPatchArgs = module_autoscaling.MetricStatusPatch.new;
  final MetricTarget = module_autoscaling.MetricTarget.new;
  final MetricTargetArgs = module_autoscaling.MetricTarget.new;
  final MetricTargetPatch = module_autoscaling.MetricTargetPatch.new;
  final MetricTargetPatchArgs = module_autoscaling.MetricTargetPatch.new;
  final MetricValueStatus = module_autoscaling.MetricValueStatus.new;
  final MetricValueStatusArgs = module_autoscaling.MetricValueStatus.new;
  final MetricValueStatusPatch = module_autoscaling.MetricValueStatusPatch.new;
  final MetricValueStatusPatchArgs =
      module_autoscaling.MetricValueStatusPatch.new;
  final ObjectMetricSource = module_autoscaling.ObjectMetricSource.new;
  final ObjectMetricSourceArgs = module_autoscaling.ObjectMetricSource.new;
  final ObjectMetricSourcePatch =
      module_autoscaling.ObjectMetricSourcePatch.new;
  final ObjectMetricSourcePatchArgs =
      module_autoscaling.ObjectMetricSourcePatch.new;
  final ObjectMetricStatus = module_autoscaling.ObjectMetricStatus.new;
  final ObjectMetricStatusArgs = module_autoscaling.ObjectMetricStatus.new;
  final ObjectMetricStatusPatch =
      module_autoscaling.ObjectMetricStatusPatch.new;
  final ObjectMetricStatusPatchArgs =
      module_autoscaling.ObjectMetricStatusPatch.new;
  final PodsMetricSource = module_autoscaling.PodsMetricSource.new;
  final PodsMetricSourceArgs = module_autoscaling.PodsMetricSource.new;
  final PodsMetricSourcePatch = module_autoscaling.PodsMetricSourcePatch.new;
  final PodsMetricSourcePatchArgs =
      module_autoscaling.PodsMetricSourcePatch.new;
  final PodsMetricStatus = module_autoscaling.PodsMetricStatus.new;
  final PodsMetricStatusArgs = module_autoscaling.PodsMetricStatus.new;
  final PodsMetricStatusPatch = module_autoscaling.PodsMetricStatusPatch.new;
  final PodsMetricStatusPatchArgs =
      module_autoscaling.PodsMetricStatusPatch.new;
  final ResourceMetricSource = module_autoscaling.ResourceMetricSource.new;
  final ResourceMetricSourceArgs = module_autoscaling.ResourceMetricSource.new;
  final ResourceMetricSourcePatch =
      module_autoscaling.ResourceMetricSourcePatch.new;
  final ResourceMetricSourcePatchArgs =
      module_autoscaling.ResourceMetricSourcePatch.new;
  final ResourceMetricStatus = module_autoscaling.ResourceMetricStatus.new;
  final ResourceMetricStatusArgs = module_autoscaling.ResourceMetricStatus.new;
  final ResourceMetricStatusPatch =
      module_autoscaling.ResourceMetricStatusPatch.new;
  final ResourceMetricStatusPatchArgs =
      module_autoscaling.ResourceMetricStatusPatch.new;
  final Scale = module_autoscaling.Scale.new;
  final ScaleArgs = module_autoscaling.Scale.new;
  final ScalePatch = module_autoscaling.ScalePatch.new;
  final ScalePatchArgs = module_autoscaling.ScalePatch.new;
  final ScaleSpec = module_autoscaling.ScaleSpec.new;
  final ScaleSpecArgs = module_autoscaling.ScaleSpec.new;
  final ScaleSpecPatch = module_autoscaling.ScaleSpecPatch.new;
  final ScaleSpecPatchArgs = module_autoscaling.ScaleSpecPatch.new;
  final ScaleStatus = module_autoscaling.ScaleStatus.new;
  final ScaleStatusArgs = module_autoscaling.ScaleStatus.new;
  final ScaleStatusPatch = module_autoscaling.ScaleStatusPatch.new;
  final ScaleStatusPatchArgs = module_autoscaling.ScaleStatusPatch.new;
}

class _BatchModuleNamespace {
  _BatchModuleNamespace();
  final CronJob = module_batch.CronJob.new;
  final CronJobArgs = module_batch.CronJob.new;
  final CronJobList = module_batch.CronJobList.new;
  final CronJobListArgs = module_batch.CronJobList.new;
  final CronJobPatch = module_batch.CronJobPatch.new;
  final CronJobPatchArgs = module_batch.CronJobPatch.new;
  final CronJobSpec = module_batch.CronJobSpec.new;
  final CronJobSpecArgs = module_batch.CronJobSpec.new;
  final CronJobSpecPatch = module_batch.CronJobSpecPatch.new;
  final CronJobSpecPatchArgs = module_batch.CronJobSpecPatch.new;
  final CronJobStatus = module_batch.CronJobStatus.new;
  final CronJobStatusArgs = module_batch.CronJobStatus.new;
  final CronJobStatusPatch = module_batch.CronJobStatusPatch.new;
  final CronJobStatusPatchArgs = module_batch.CronJobStatusPatch.new;
  final Job = module_batch.Job.new;
  final JobArgs = module_batch.Job.new;
  final JobCondition = module_batch.JobCondition.new;
  final JobConditionArgs = module_batch.JobCondition.new;
  final JobConditionPatch = module_batch.JobConditionPatch.new;
  final JobConditionPatchArgs = module_batch.JobConditionPatch.new;
  final JobList = module_batch.JobList.new;
  final JobListArgs = module_batch.JobList.new;
  final JobPatch = module_batch.JobPatch.new;
  final JobPatchArgs = module_batch.JobPatch.new;
  final JobSchedulingConfiguration =
      module_batch.JobSchedulingConfiguration.new;
  final JobSchedulingConfigurationArgs =
      module_batch.JobSchedulingConfiguration.new;
  final JobSchedulingConfigurationPatch =
      module_batch.JobSchedulingConfigurationPatch.new;
  final JobSchedulingConfigurationPatchArgs =
      module_batch.JobSchedulingConfigurationPatch.new;
  final JobSpec = module_batch.JobSpec.new;
  final JobSpecArgs = module_batch.JobSpec.new;
  final JobSpecPatch = module_batch.JobSpecPatch.new;
  final JobSpecPatchArgs = module_batch.JobSpecPatch.new;
  final JobStatus = module_batch.JobStatus.new;
  final JobStatusArgs = module_batch.JobStatus.new;
  final JobStatusPatch = module_batch.JobStatusPatch.new;
  final JobStatusPatchArgs = module_batch.JobStatusPatch.new;
  final JobTemplateSpec = module_batch.JobTemplateSpec.new;
  final JobTemplateSpecArgs = module_batch.JobTemplateSpec.new;
  final JobTemplateSpecPatch = module_batch.JobTemplateSpecPatch.new;
  final JobTemplateSpecPatchArgs = module_batch.JobTemplateSpecPatch.new;
  final PodFailurePolicy = module_batch.PodFailurePolicy.new;
  final PodFailurePolicyArgs = module_batch.PodFailurePolicy.new;
  final PodFailurePolicyOnExitCodesRequirement =
      module_batch.PodFailurePolicyOnExitCodesRequirement.new;
  final PodFailurePolicyOnExitCodesRequirementArgs =
      module_batch.PodFailurePolicyOnExitCodesRequirement.new;
  final PodFailurePolicyOnExitCodesRequirementPatch =
      module_batch.PodFailurePolicyOnExitCodesRequirementPatch.new;
  final PodFailurePolicyOnExitCodesRequirementPatchArgs =
      module_batch.PodFailurePolicyOnExitCodesRequirementPatch.new;
  final PodFailurePolicyOnPodConditionsPattern =
      module_batch.PodFailurePolicyOnPodConditionsPattern.new;
  final PodFailurePolicyOnPodConditionsPatternArgs =
      module_batch.PodFailurePolicyOnPodConditionsPattern.new;
  final PodFailurePolicyOnPodConditionsPatternPatch =
      module_batch.PodFailurePolicyOnPodConditionsPatternPatch.new;
  final PodFailurePolicyOnPodConditionsPatternPatchArgs =
      module_batch.PodFailurePolicyOnPodConditionsPatternPatch.new;
  final PodFailurePolicyPatch = module_batch.PodFailurePolicyPatch.new;
  final PodFailurePolicyPatchArgs = module_batch.PodFailurePolicyPatch.new;
  final PodFailurePolicyRule = module_batch.PodFailurePolicyRule.new;
  final PodFailurePolicyRuleArgs = module_batch.PodFailurePolicyRule.new;
  final PodFailurePolicyRulePatch = module_batch.PodFailurePolicyRulePatch.new;
  final PodFailurePolicyRulePatchArgs =
      module_batch.PodFailurePolicyRulePatch.new;
  final SuccessPolicy = module_batch.SuccessPolicy.new;
  final SuccessPolicyArgs = module_batch.SuccessPolicy.new;
  final SuccessPolicyPatch = module_batch.SuccessPolicyPatch.new;
  final SuccessPolicyPatchArgs = module_batch.SuccessPolicyPatch.new;
  final SuccessPolicyRule = module_batch.SuccessPolicyRule.new;
  final SuccessPolicyRuleArgs = module_batch.SuccessPolicyRule.new;
  final SuccessPolicyRulePatch = module_batch.SuccessPolicyRulePatch.new;
  final SuccessPolicyRulePatchArgs = module_batch.SuccessPolicyRulePatch.new;
  final UncountedTerminatedPods = module_batch.UncountedTerminatedPods.new;
  final UncountedTerminatedPodsArgs = module_batch.UncountedTerminatedPods.new;
  final UncountedTerminatedPodsPatch =
      module_batch.UncountedTerminatedPodsPatch.new;
  final UncountedTerminatedPodsPatchArgs =
      module_batch.UncountedTerminatedPodsPatch.new;
}

class _CertificatesK8sIoModuleNamespace {
  _CertificatesK8sIoModuleNamespace();
  final CertificateSigningRequest =
      module_certificates_k8s_io.CertificateSigningRequest.new;
  final CertificateSigningRequestArgs =
      module_certificates_k8s_io.CertificateSigningRequest.new;
  final CertificateSigningRequestCondition =
      module_certificates_k8s_io.CertificateSigningRequestCondition.new;
  final CertificateSigningRequestConditionArgs =
      module_certificates_k8s_io.CertificateSigningRequestCondition.new;
  final CertificateSigningRequestConditionPatch =
      module_certificates_k8s_io.CertificateSigningRequestConditionPatch.new;
  final CertificateSigningRequestConditionPatchArgs =
      module_certificates_k8s_io.CertificateSigningRequestConditionPatch.new;
  final CertificateSigningRequestList =
      module_certificates_k8s_io.CertificateSigningRequestList.new;
  final CertificateSigningRequestListArgs =
      module_certificates_k8s_io.CertificateSigningRequestList.new;
  final CertificateSigningRequestPatch =
      module_certificates_k8s_io.CertificateSigningRequestPatch.new;
  final CertificateSigningRequestPatchArgs =
      module_certificates_k8s_io.CertificateSigningRequestPatch.new;
  final CertificateSigningRequestSpec =
      module_certificates_k8s_io.CertificateSigningRequestSpec.new;
  final CertificateSigningRequestSpecArgs =
      module_certificates_k8s_io.CertificateSigningRequestSpec.new;
  final CertificateSigningRequestSpecPatch =
      module_certificates_k8s_io.CertificateSigningRequestSpecPatch.new;
  final CertificateSigningRequestSpecPatchArgs =
      module_certificates_k8s_io.CertificateSigningRequestSpecPatch.new;
  final CertificateSigningRequestStatus =
      module_certificates_k8s_io.CertificateSigningRequestStatus.new;
  final CertificateSigningRequestStatusArgs =
      module_certificates_k8s_io.CertificateSigningRequestStatus.new;
  final CertificateSigningRequestStatusPatch =
      module_certificates_k8s_io.CertificateSigningRequestStatusPatch.new;
  final CertificateSigningRequestStatusPatchArgs =
      module_certificates_k8s_io.CertificateSigningRequestStatusPatch.new;
  final ClusterTrustBundle = module_certificates_k8s_io.ClusterTrustBundle.new;
  final ClusterTrustBundleArgs =
      module_certificates_k8s_io.ClusterTrustBundle.new;
  final ClusterTrustBundleList =
      module_certificates_k8s_io.ClusterTrustBundleList.new;
  final ClusterTrustBundleListArgs =
      module_certificates_k8s_io.ClusterTrustBundleList.new;
  final ClusterTrustBundlePatch =
      module_certificates_k8s_io.ClusterTrustBundlePatch.new;
  final ClusterTrustBundlePatchArgs =
      module_certificates_k8s_io.ClusterTrustBundlePatch.new;
  final ClusterTrustBundleSpec =
      module_certificates_k8s_io.ClusterTrustBundleSpec.new;
  final ClusterTrustBundleSpecArgs =
      module_certificates_k8s_io.ClusterTrustBundleSpec.new;
  final ClusterTrustBundleSpecPatch =
      module_certificates_k8s_io.ClusterTrustBundleSpecPatch.new;
  final ClusterTrustBundleSpecPatchArgs =
      module_certificates_k8s_io.ClusterTrustBundleSpecPatch.new;
  final PodCertificateRequest =
      module_certificates_k8s_io.PodCertificateRequest.new;
  final PodCertificateRequestArgs =
      module_certificates_k8s_io.PodCertificateRequest.new;
  final PodCertificateRequestList =
      module_certificates_k8s_io.PodCertificateRequestList.new;
  final PodCertificateRequestListArgs =
      module_certificates_k8s_io.PodCertificateRequestList.new;
  final PodCertificateRequestPatch =
      module_certificates_k8s_io.PodCertificateRequestPatch.new;
  final PodCertificateRequestPatchArgs =
      module_certificates_k8s_io.PodCertificateRequestPatch.new;
  final PodCertificateRequestSpec =
      module_certificates_k8s_io.PodCertificateRequestSpec.new;
  final PodCertificateRequestSpecArgs =
      module_certificates_k8s_io.PodCertificateRequestSpec.new;
  final PodCertificateRequestSpecPatch =
      module_certificates_k8s_io.PodCertificateRequestSpecPatch.new;
  final PodCertificateRequestSpecPatchArgs =
      module_certificates_k8s_io.PodCertificateRequestSpecPatch.new;
  final PodCertificateRequestStatus =
      module_certificates_k8s_io.PodCertificateRequestStatus.new;
  final PodCertificateRequestStatusArgs =
      module_certificates_k8s_io.PodCertificateRequestStatus.new;
  final PodCertificateRequestStatusPatch =
      module_certificates_k8s_io.PodCertificateRequestStatusPatch.new;
  final PodCertificateRequestStatusPatchArgs =
      module_certificates_k8s_io.PodCertificateRequestStatusPatch.new;
}

class _CoordinationK8sIoModuleNamespace {
  _CoordinationK8sIoModuleNamespace();
  final Lease = module_coordination_k8s_io.Lease.new;
  final LeaseArgs = module_coordination_k8s_io.Lease.new;
  final LeaseCandidate = module_coordination_k8s_io.LeaseCandidate.new;
  final LeaseCandidateArgs = module_coordination_k8s_io.LeaseCandidate.new;
  final LeaseCandidateList = module_coordination_k8s_io.LeaseCandidateList.new;
  final LeaseCandidateListArgs =
      module_coordination_k8s_io.LeaseCandidateList.new;
  final LeaseCandidatePatch =
      module_coordination_k8s_io.LeaseCandidatePatch.new;
  final LeaseCandidatePatchArgs =
      module_coordination_k8s_io.LeaseCandidatePatch.new;
  final LeaseCandidateSpec = module_coordination_k8s_io.LeaseCandidateSpec.new;
  final LeaseCandidateSpecArgs =
      module_coordination_k8s_io.LeaseCandidateSpec.new;
  final LeaseCandidateSpecPatch =
      module_coordination_k8s_io.LeaseCandidateSpecPatch.new;
  final LeaseCandidateSpecPatchArgs =
      module_coordination_k8s_io.LeaseCandidateSpecPatch.new;
  final LeaseList = module_coordination_k8s_io.LeaseList.new;
  final LeaseListArgs = module_coordination_k8s_io.LeaseList.new;
  final LeasePatch = module_coordination_k8s_io.LeasePatch.new;
  final LeasePatchArgs = module_coordination_k8s_io.LeasePatch.new;
  final LeaseSpec = module_coordination_k8s_io.LeaseSpec.new;
  final LeaseSpecArgs = module_coordination_k8s_io.LeaseSpec.new;
  final LeaseSpecPatch = module_coordination_k8s_io.LeaseSpecPatch.new;
  final LeaseSpecPatchArgs = module_coordination_k8s_io.LeaseSpecPatch.new;
}

class _CoreModuleNamespace {
  _CoreModuleNamespace();
  final AWSElasticBlockStoreVolumeSource =
      module_core.AWSElasticBlockStoreVolumeSource.new;
  final AWSElasticBlockStoreVolumeSourceArgs =
      module_core.AWSElasticBlockStoreVolumeSource.new;
  final AWSElasticBlockStoreVolumeSourcePatch =
      module_core.AWSElasticBlockStoreVolumeSourcePatch.new;
  final AWSElasticBlockStoreVolumeSourcePatchArgs =
      module_core.AWSElasticBlockStoreVolumeSourcePatch.new;
  final Affinity = module_core.Affinity.new;
  final AffinityArgs = module_core.Affinity.new;
  final AffinityPatch = module_core.AffinityPatch.new;
  final AffinityPatchArgs = module_core.AffinityPatch.new;
  final AppArmorProfile = module_core.AppArmorProfile.new;
  final AppArmorProfileArgs = module_core.AppArmorProfile.new;
  final AppArmorProfilePatch = module_core.AppArmorProfilePatch.new;
  final AppArmorProfilePatchArgs = module_core.AppArmorProfilePatch.new;
  final AttachedVolume = module_core.AttachedVolume.new;
  final AttachedVolumeArgs = module_core.AttachedVolume.new;
  final AttachedVolumePatch = module_core.AttachedVolumePatch.new;
  final AttachedVolumePatchArgs = module_core.AttachedVolumePatch.new;
  final AzureDiskVolumeSource = module_core.AzureDiskVolumeSource.new;
  final AzureDiskVolumeSourceArgs = module_core.AzureDiskVolumeSource.new;
  final AzureDiskVolumeSourcePatch = module_core.AzureDiskVolumeSourcePatch.new;
  final AzureDiskVolumeSourcePatchArgs =
      module_core.AzureDiskVolumeSourcePatch.new;
  final AzureFilePersistentVolumeSource =
      module_core.AzureFilePersistentVolumeSource.new;
  final AzureFilePersistentVolumeSourceArgs =
      module_core.AzureFilePersistentVolumeSource.new;
  final AzureFilePersistentVolumeSourcePatch =
      module_core.AzureFilePersistentVolumeSourcePatch.new;
  final AzureFilePersistentVolumeSourcePatchArgs =
      module_core.AzureFilePersistentVolumeSourcePatch.new;
  final AzureFileVolumeSource = module_core.AzureFileVolumeSource.new;
  final AzureFileVolumeSourceArgs = module_core.AzureFileVolumeSource.new;
  final AzureFileVolumeSourcePatch = module_core.AzureFileVolumeSourcePatch.new;
  final AzureFileVolumeSourcePatchArgs =
      module_core.AzureFileVolumeSourcePatch.new;
  final Binding = module_core.Binding.new;
  final BindingArgs = module_core.Binding.new;
  final BindingPatch = module_core.BindingPatch.new;
  final BindingPatchArgs = module_core.BindingPatch.new;
  final CSIPersistentVolumeSource = module_core.CSIPersistentVolumeSource.new;
  final CSIPersistentVolumeSourceArgs =
      module_core.CSIPersistentVolumeSource.new;
  final CSIPersistentVolumeSourcePatch =
      module_core.CSIPersistentVolumeSourcePatch.new;
  final CSIPersistentVolumeSourcePatchArgs =
      module_core.CSIPersistentVolumeSourcePatch.new;
  final CSIVolumeSource = module_core.CSIVolumeSource.new;
  final CSIVolumeSourceArgs = module_core.CSIVolumeSource.new;
  final CSIVolumeSourcePatch = module_core.CSIVolumeSourcePatch.new;
  final CSIVolumeSourcePatchArgs = module_core.CSIVolumeSourcePatch.new;
  final Capabilities = module_core.Capabilities.new;
  final CapabilitiesArgs = module_core.Capabilities.new;
  final CapabilitiesPatch = module_core.CapabilitiesPatch.new;
  final CapabilitiesPatchArgs = module_core.CapabilitiesPatch.new;
  final CephFSPersistentVolumeSource =
      module_core.CephFSPersistentVolumeSource.new;
  final CephFSPersistentVolumeSourceArgs =
      module_core.CephFSPersistentVolumeSource.new;
  final CephFSPersistentVolumeSourcePatch =
      module_core.CephFSPersistentVolumeSourcePatch.new;
  final CephFSPersistentVolumeSourcePatchArgs =
      module_core.CephFSPersistentVolumeSourcePatch.new;
  final CephFSVolumeSource = module_core.CephFSVolumeSource.new;
  final CephFSVolumeSourceArgs = module_core.CephFSVolumeSource.new;
  final CephFSVolumeSourcePatch = module_core.CephFSVolumeSourcePatch.new;
  final CephFSVolumeSourcePatchArgs = module_core.CephFSVolumeSourcePatch.new;
  final CinderPersistentVolumeSource =
      module_core.CinderPersistentVolumeSource.new;
  final CinderPersistentVolumeSourceArgs =
      module_core.CinderPersistentVolumeSource.new;
  final CinderPersistentVolumeSourcePatch =
      module_core.CinderPersistentVolumeSourcePatch.new;
  final CinderPersistentVolumeSourcePatchArgs =
      module_core.CinderPersistentVolumeSourcePatch.new;
  final CinderVolumeSource = module_core.CinderVolumeSource.new;
  final CinderVolumeSourceArgs = module_core.CinderVolumeSource.new;
  final CinderVolumeSourcePatch = module_core.CinderVolumeSourcePatch.new;
  final CinderVolumeSourcePatchArgs = module_core.CinderVolumeSourcePatch.new;
  final ClaimSource = module_core.ClaimSource.new;
  final ClaimSourceArgs = module_core.ClaimSource.new;
  final ClaimSourcePatch = module_core.ClaimSourcePatch.new;
  final ClaimSourcePatchArgs = module_core.ClaimSourcePatch.new;
  final ClientIPConfig = module_core.ClientIPConfig.new;
  final ClientIPConfigArgs = module_core.ClientIPConfig.new;
  final ClientIPConfigPatch = module_core.ClientIPConfigPatch.new;
  final ClientIPConfigPatchArgs = module_core.ClientIPConfigPatch.new;
  final ClusterTrustBundleProjection =
      module_core.ClusterTrustBundleProjection.new;
  final ClusterTrustBundleProjectionArgs =
      module_core.ClusterTrustBundleProjection.new;
  final ClusterTrustBundleProjectionPatch =
      module_core.ClusterTrustBundleProjectionPatch.new;
  final ClusterTrustBundleProjectionPatchArgs =
      module_core.ClusterTrustBundleProjectionPatch.new;
  final ComponentCondition = module_core.ComponentCondition.new;
  final ComponentConditionArgs = module_core.ComponentCondition.new;
  final ComponentConditionPatch = module_core.ComponentConditionPatch.new;
  final ComponentConditionPatchArgs = module_core.ComponentConditionPatch.new;
  final ComponentStatus = module_core.ComponentStatus.new;
  final ComponentStatusArgs = module_core.ComponentStatus.new;
  final ComponentStatusList = module_core.ComponentStatusList.new;
  final ComponentStatusListArgs = module_core.ComponentStatusList.new;
  final ComponentStatusPatch = module_core.ComponentStatusPatch.new;
  final ComponentStatusPatchArgs = module_core.ComponentStatusPatch.new;
  final ConfigMap = module_core.ConfigMap.new;
  final ConfigMapArgs = module_core.ConfigMap.new;
  final ConfigMapEnvSource = module_core.ConfigMapEnvSource.new;
  final ConfigMapEnvSourceArgs = module_core.ConfigMapEnvSource.new;
  final ConfigMapEnvSourcePatch = module_core.ConfigMapEnvSourcePatch.new;
  final ConfigMapEnvSourcePatchArgs = module_core.ConfigMapEnvSourcePatch.new;
  final ConfigMapKeySelector = module_core.ConfigMapKeySelector.new;
  final ConfigMapKeySelectorArgs = module_core.ConfigMapKeySelector.new;
  final ConfigMapKeySelectorPatch = module_core.ConfigMapKeySelectorPatch.new;
  final ConfigMapKeySelectorPatchArgs =
      module_core.ConfigMapKeySelectorPatch.new;
  final ConfigMapList = module_core.ConfigMapList.new;
  final ConfigMapListArgs = module_core.ConfigMapList.new;
  final ConfigMapNodeConfigSource = module_core.ConfigMapNodeConfigSource.new;
  final ConfigMapNodeConfigSourceArgs =
      module_core.ConfigMapNodeConfigSource.new;
  final ConfigMapNodeConfigSourcePatch =
      module_core.ConfigMapNodeConfigSourcePatch.new;
  final ConfigMapNodeConfigSourcePatchArgs =
      module_core.ConfigMapNodeConfigSourcePatch.new;
  final ConfigMapPatch = module_core.ConfigMapPatch.new;
  final ConfigMapPatchArgs = module_core.ConfigMapPatch.new;
  final ConfigMapProjection = module_core.ConfigMapProjection.new;
  final ConfigMapProjectionArgs = module_core.ConfigMapProjection.new;
  final ConfigMapProjectionPatch = module_core.ConfigMapProjectionPatch.new;
  final ConfigMapProjectionPatchArgs = module_core.ConfigMapProjectionPatch.new;
  final ConfigMapVolumeSource = module_core.ConfigMapVolumeSource.new;
  final ConfigMapVolumeSourceArgs = module_core.ConfigMapVolumeSource.new;
  final ConfigMapVolumeSourcePatch = module_core.ConfigMapVolumeSourcePatch.new;
  final ConfigMapVolumeSourcePatchArgs =
      module_core.ConfigMapVolumeSourcePatch.new;
  final Container = module_core.Container.new;
  final ContainerArgs = module_core.Container.new;
  final ContainerExtendedResourceRequest =
      module_core.ContainerExtendedResourceRequest.new;
  final ContainerExtendedResourceRequestArgs =
      module_core.ContainerExtendedResourceRequest.new;
  final ContainerExtendedResourceRequestPatch =
      module_core.ContainerExtendedResourceRequestPatch.new;
  final ContainerExtendedResourceRequestPatchArgs =
      module_core.ContainerExtendedResourceRequestPatch.new;
  final ContainerImage = module_core.ContainerImage.new;
  final ContainerImageArgs = module_core.ContainerImage.new;
  final ContainerImagePatch = module_core.ContainerImagePatch.new;
  final ContainerImagePatchArgs = module_core.ContainerImagePatch.new;
  final ContainerPatch = module_core.ContainerPatch.new;
  final ContainerPatchArgs = module_core.ContainerPatch.new;
  final ContainerPort = module_core.ContainerPort.new;
  final ContainerPortArgs = module_core.ContainerPort.new;
  final ContainerPortPatch = module_core.ContainerPortPatch.new;
  final ContainerPortPatchArgs = module_core.ContainerPortPatch.new;
  final ContainerResizePolicy = module_core.ContainerResizePolicy.new;
  final ContainerResizePolicyArgs = module_core.ContainerResizePolicy.new;
  final ContainerResizePolicyPatch = module_core.ContainerResizePolicyPatch.new;
  final ContainerResizePolicyPatchArgs =
      module_core.ContainerResizePolicyPatch.new;
  final ContainerRestartRule = module_core.ContainerRestartRule.new;
  final ContainerRestartRuleArgs = module_core.ContainerRestartRule.new;
  final ContainerRestartRuleOnExitCodes =
      module_core.ContainerRestartRuleOnExitCodes.new;
  final ContainerRestartRuleOnExitCodesArgs =
      module_core.ContainerRestartRuleOnExitCodes.new;
  final ContainerRestartRuleOnExitCodesPatch =
      module_core.ContainerRestartRuleOnExitCodesPatch.new;
  final ContainerRestartRuleOnExitCodesPatchArgs =
      module_core.ContainerRestartRuleOnExitCodesPatch.new;
  final ContainerRestartRulePatch = module_core.ContainerRestartRulePatch.new;
  final ContainerRestartRulePatchArgs =
      module_core.ContainerRestartRulePatch.new;
  final ContainerState = module_core.ContainerState.new;
  final ContainerStateArgs = module_core.ContainerState.new;
  final ContainerStatePatch = module_core.ContainerStatePatch.new;
  final ContainerStatePatchArgs = module_core.ContainerStatePatch.new;
  final ContainerStateRunning = module_core.ContainerStateRunning.new;
  final ContainerStateRunningArgs = module_core.ContainerStateRunning.new;
  final ContainerStateRunningPatch = module_core.ContainerStateRunningPatch.new;
  final ContainerStateRunningPatchArgs =
      module_core.ContainerStateRunningPatch.new;
  final ContainerStateTerminated = module_core.ContainerStateTerminated.new;
  final ContainerStateTerminatedArgs = module_core.ContainerStateTerminated.new;
  final ContainerStateTerminatedPatch =
      module_core.ContainerStateTerminatedPatch.new;
  final ContainerStateTerminatedPatchArgs =
      module_core.ContainerStateTerminatedPatch.new;
  final ContainerStateWaiting = module_core.ContainerStateWaiting.new;
  final ContainerStateWaitingArgs = module_core.ContainerStateWaiting.new;
  final ContainerStateWaitingPatch = module_core.ContainerStateWaitingPatch.new;
  final ContainerStateWaitingPatchArgs =
      module_core.ContainerStateWaitingPatch.new;
  final ContainerStatus = module_core.ContainerStatus.new;
  final ContainerStatusArgs = module_core.ContainerStatus.new;
  final ContainerStatusPatch = module_core.ContainerStatusPatch.new;
  final ContainerStatusPatchArgs = module_core.ContainerStatusPatch.new;
  final ContainerUser = module_core.ContainerUser.new;
  final ContainerUserArgs = module_core.ContainerUser.new;
  final ContainerUserPatch = module_core.ContainerUserPatch.new;
  final ContainerUserPatchArgs = module_core.ContainerUserPatch.new;
  final DaemonEndpoint = module_core.DaemonEndpoint.new;
  final DaemonEndpointArgs = module_core.DaemonEndpoint.new;
  final DaemonEndpointPatch = module_core.DaemonEndpointPatch.new;
  final DaemonEndpointPatchArgs = module_core.DaemonEndpointPatch.new;
  final DownwardAPIProjection = module_core.DownwardAPIProjection.new;
  final DownwardAPIProjectionArgs = module_core.DownwardAPIProjection.new;
  final DownwardAPIProjectionPatch = module_core.DownwardAPIProjectionPatch.new;
  final DownwardAPIProjectionPatchArgs =
      module_core.DownwardAPIProjectionPatch.new;
  final DownwardAPIVolumeFile = module_core.DownwardAPIVolumeFile.new;
  final DownwardAPIVolumeFileArgs = module_core.DownwardAPIVolumeFile.new;
  final DownwardAPIVolumeFilePatch = module_core.DownwardAPIVolumeFilePatch.new;
  final DownwardAPIVolumeFilePatchArgs =
      module_core.DownwardAPIVolumeFilePatch.new;
  final DownwardAPIVolumeSource = module_core.DownwardAPIVolumeSource.new;
  final DownwardAPIVolumeSourceArgs = module_core.DownwardAPIVolumeSource.new;
  final DownwardAPIVolumeSourcePatch =
      module_core.DownwardAPIVolumeSourcePatch.new;
  final DownwardAPIVolumeSourcePatchArgs =
      module_core.DownwardAPIVolumeSourcePatch.new;
  final EmptyDirVolumeSource = module_core.EmptyDirVolumeSource.new;
  final EmptyDirVolumeSourceArgs = module_core.EmptyDirVolumeSource.new;
  final EmptyDirVolumeSourcePatch = module_core.EmptyDirVolumeSourcePatch.new;
  final EmptyDirVolumeSourcePatchArgs =
      module_core.EmptyDirVolumeSourcePatch.new;
  final EndpointAddress = module_core.EndpointAddress.new;
  final EndpointAddressArgs = module_core.EndpointAddress.new;
  final EndpointAddressPatch = module_core.EndpointAddressPatch.new;
  final EndpointAddressPatchArgs = module_core.EndpointAddressPatch.new;
  final EndpointPort = module_core.EndpointPort.new;
  final EndpointPortArgs = module_core.EndpointPort.new;
  final EndpointPortPatch = module_core.EndpointPortPatch.new;
  final EndpointPortPatchArgs = module_core.EndpointPortPatch.new;
  final EndpointSubset = module_core.EndpointSubset.new;
  final EndpointSubsetArgs = module_core.EndpointSubset.new;
  final EndpointSubsetPatch = module_core.EndpointSubsetPatch.new;
  final EndpointSubsetPatchArgs = module_core.EndpointSubsetPatch.new;
  final Endpoints = module_core.Endpoints.new;
  final EndpointsArgs = module_core.Endpoints.new;
  final EndpointsList = module_core.EndpointsList.new;
  final EndpointsListArgs = module_core.EndpointsList.new;
  final EndpointsPatch = module_core.EndpointsPatch.new;
  final EndpointsPatchArgs = module_core.EndpointsPatch.new;
  final EnvFromSource = module_core.EnvFromSource.new;
  final EnvFromSourceArgs = module_core.EnvFromSource.new;
  final EnvFromSourcePatch = module_core.EnvFromSourcePatch.new;
  final EnvFromSourcePatchArgs = module_core.EnvFromSourcePatch.new;
  final EnvVar = module_core.EnvVar.new;
  final EnvVarArgs = module_core.EnvVar.new;
  final EnvVarPatch = module_core.EnvVarPatch.new;
  final EnvVarPatchArgs = module_core.EnvVarPatch.new;
  final EnvVarSource = module_core.EnvVarSource.new;
  final EnvVarSourceArgs = module_core.EnvVarSource.new;
  final EnvVarSourcePatch = module_core.EnvVarSourcePatch.new;
  final EnvVarSourcePatchArgs = module_core.EnvVarSourcePatch.new;
  final EphemeralContainer = module_core.EphemeralContainer.new;
  final EphemeralContainerArgs = module_core.EphemeralContainer.new;
  final EphemeralContainerPatch = module_core.EphemeralContainerPatch.new;
  final EphemeralContainerPatchArgs = module_core.EphemeralContainerPatch.new;
  final EphemeralVolumeSource = module_core.EphemeralVolumeSource.new;
  final EphemeralVolumeSourceArgs = module_core.EphemeralVolumeSource.new;
  final EphemeralVolumeSourcePatch = module_core.EphemeralVolumeSourcePatch.new;
  final EphemeralVolumeSourcePatchArgs =
      module_core.EphemeralVolumeSourcePatch.new;
  final Event = module_core.Event.new;
  final EventArgs = module_core.Event.new;
  final EventList = module_core.EventList.new;
  final EventListArgs = module_core.EventList.new;
  final EventPatch = module_core.EventPatch.new;
  final EventPatchArgs = module_core.EventPatch.new;
  final EventSeries = module_core.EventSeries.new;
  final EventSeriesArgs = module_core.EventSeries.new;
  final EventSeriesPatch = module_core.EventSeriesPatch.new;
  final EventSeriesPatchArgs = module_core.EventSeriesPatch.new;
  final EventSource = module_core.EventSource.new;
  final EventSourceArgs = module_core.EventSource.new;
  final EventSourcePatch = module_core.EventSourcePatch.new;
  final EventSourcePatchArgs = module_core.EventSourcePatch.new;
  final EvictionResponder = module_core.EvictionResponder.new;
  final EvictionResponderArgs = module_core.EvictionResponder.new;
  final EvictionResponderPatch = module_core.EvictionResponderPatch.new;
  final EvictionResponderPatchArgs = module_core.EvictionResponderPatch.new;
  final ExecAction = module_core.ExecAction.new;
  final ExecActionArgs = module_core.ExecAction.new;
  final ExecActionPatch = module_core.ExecActionPatch.new;
  final ExecActionPatchArgs = module_core.ExecActionPatch.new;
  final FCVolumeSource = module_core.FCVolumeSource.new;
  final FCVolumeSourceArgs = module_core.FCVolumeSource.new;
  final FCVolumeSourcePatch = module_core.FCVolumeSourcePatch.new;
  final FCVolumeSourcePatchArgs = module_core.FCVolumeSourcePatch.new;
  final FileKeySelector = module_core.FileKeySelector.new;
  final FileKeySelectorArgs = module_core.FileKeySelector.new;
  final FileKeySelectorPatch = module_core.FileKeySelectorPatch.new;
  final FileKeySelectorPatchArgs = module_core.FileKeySelectorPatch.new;
  final FlexPersistentVolumeSource = module_core.FlexPersistentVolumeSource.new;
  final FlexPersistentVolumeSourceArgs =
      module_core.FlexPersistentVolumeSource.new;
  final FlexPersistentVolumeSourcePatch =
      module_core.FlexPersistentVolumeSourcePatch.new;
  final FlexPersistentVolumeSourcePatchArgs =
      module_core.FlexPersistentVolumeSourcePatch.new;
  final FlexVolumeSource = module_core.FlexVolumeSource.new;
  final FlexVolumeSourceArgs = module_core.FlexVolumeSource.new;
  final FlexVolumeSourcePatch = module_core.FlexVolumeSourcePatch.new;
  final FlexVolumeSourcePatchArgs = module_core.FlexVolumeSourcePatch.new;
  final FlockerVolumeSource = module_core.FlockerVolumeSource.new;
  final FlockerVolumeSourceArgs = module_core.FlockerVolumeSource.new;
  final FlockerVolumeSourcePatch = module_core.FlockerVolumeSourcePatch.new;
  final FlockerVolumeSourcePatchArgs = module_core.FlockerVolumeSourcePatch.new;
  final GCEPersistentDiskVolumeSource =
      module_core.GCEPersistentDiskVolumeSource.new;
  final GCEPersistentDiskVolumeSourceArgs =
      module_core.GCEPersistentDiskVolumeSource.new;
  final GCEPersistentDiskVolumeSourcePatch =
      module_core.GCEPersistentDiskVolumeSourcePatch.new;
  final GCEPersistentDiskVolumeSourcePatchArgs =
      module_core.GCEPersistentDiskVolumeSourcePatch.new;
  final GRPCAction = module_core.GRPCAction.new;
  final GRPCActionArgs = module_core.GRPCAction.new;
  final GRPCActionPatch = module_core.GRPCActionPatch.new;
  final GRPCActionPatchArgs = module_core.GRPCActionPatch.new;
  final GitRepoVolumeSource = module_core.GitRepoVolumeSource.new;
  final GitRepoVolumeSourceArgs = module_core.GitRepoVolumeSource.new;
  final GitRepoVolumeSourcePatch = module_core.GitRepoVolumeSourcePatch.new;
  final GitRepoVolumeSourcePatchArgs = module_core.GitRepoVolumeSourcePatch.new;
  final GlusterfsPersistentVolumeSource =
      module_core.GlusterfsPersistentVolumeSource.new;
  final GlusterfsPersistentVolumeSourceArgs =
      module_core.GlusterfsPersistentVolumeSource.new;
  final GlusterfsPersistentVolumeSourcePatch =
      module_core.GlusterfsPersistentVolumeSourcePatch.new;
  final GlusterfsPersistentVolumeSourcePatchArgs =
      module_core.GlusterfsPersistentVolumeSourcePatch.new;
  final GlusterfsVolumeSource = module_core.GlusterfsVolumeSource.new;
  final GlusterfsVolumeSourceArgs = module_core.GlusterfsVolumeSource.new;
  final GlusterfsVolumeSourcePatch = module_core.GlusterfsVolumeSourcePatch.new;
  final GlusterfsVolumeSourcePatchArgs =
      module_core.GlusterfsVolumeSourcePatch.new;
  final HTTPGetAction = module_core.HTTPGetAction.new;
  final HTTPGetActionArgs = module_core.HTTPGetAction.new;
  final HTTPGetActionPatch = module_core.HTTPGetActionPatch.new;
  final HTTPGetActionPatchArgs = module_core.HTTPGetActionPatch.new;
  final HTTPHeader = module_core.HTTPHeader.new;
  final HTTPHeaderArgs = module_core.HTTPHeader.new;
  final HTTPHeaderPatch = module_core.HTTPHeaderPatch.new;
  final HTTPHeaderPatchArgs = module_core.HTTPHeaderPatch.new;
  final Handler = module_core.Handler.new;
  final HandlerArgs = module_core.Handler.new;
  final HandlerPatch = module_core.HandlerPatch.new;
  final HandlerPatchArgs = module_core.HandlerPatch.new;
  final HostAlias = module_core.HostAlias.new;
  final HostAliasArgs = module_core.HostAlias.new;
  final HostAliasPatch = module_core.HostAliasPatch.new;
  final HostAliasPatchArgs = module_core.HostAliasPatch.new;
  final HostIP = module_core.HostIP.new;
  final HostIPArgs = module_core.HostIP.new;
  final HostIPPatch = module_core.HostIPPatch.new;
  final HostIPPatchArgs = module_core.HostIPPatch.new;
  final HostPathVolumeSource = module_core.HostPathVolumeSource.new;
  final HostPathVolumeSourceArgs = module_core.HostPathVolumeSource.new;
  final HostPathVolumeSourcePatch = module_core.HostPathVolumeSourcePatch.new;
  final HostPathVolumeSourcePatchArgs =
      module_core.HostPathVolumeSourcePatch.new;
  final ISCSIPersistentVolumeSource =
      module_core.ISCSIPersistentVolumeSource.new;
  final ISCSIPersistentVolumeSourceArgs =
      module_core.ISCSIPersistentVolumeSource.new;
  final ISCSIPersistentVolumeSourcePatch =
      module_core.ISCSIPersistentVolumeSourcePatch.new;
  final ISCSIPersistentVolumeSourcePatchArgs =
      module_core.ISCSIPersistentVolumeSourcePatch.new;
  final ISCSIVolumeSource = module_core.ISCSIVolumeSource.new;
  final ISCSIVolumeSourceArgs = module_core.ISCSIVolumeSource.new;
  final ISCSIVolumeSourcePatch = module_core.ISCSIVolumeSourcePatch.new;
  final ISCSIVolumeSourcePatchArgs = module_core.ISCSIVolumeSourcePatch.new;
  final ImageVolumeSource = module_core.ImageVolumeSource.new;
  final ImageVolumeSourceArgs = module_core.ImageVolumeSource.new;
  final ImageVolumeSourcePatch = module_core.ImageVolumeSourcePatch.new;
  final ImageVolumeSourcePatchArgs = module_core.ImageVolumeSourcePatch.new;
  final ImageVolumeStatus = module_core.ImageVolumeStatus.new;
  final ImageVolumeStatusArgs = module_core.ImageVolumeStatus.new;
  final ImageVolumeStatusPatch = module_core.ImageVolumeStatusPatch.new;
  final ImageVolumeStatusPatchArgs = module_core.ImageVolumeStatusPatch.new;
  final KeyToPath = module_core.KeyToPath.new;
  final KeyToPathArgs = module_core.KeyToPath.new;
  final KeyToPathPatch = module_core.KeyToPathPatch.new;
  final KeyToPathPatchArgs = module_core.KeyToPathPatch.new;
  final Lifecycle = module_core.Lifecycle.new;
  final LifecycleArgs = module_core.Lifecycle.new;
  final LifecycleHandler = module_core.LifecycleHandler.new;
  final LifecycleHandlerArgs = module_core.LifecycleHandler.new;
  final LifecycleHandlerPatch = module_core.LifecycleHandlerPatch.new;
  final LifecycleHandlerPatchArgs = module_core.LifecycleHandlerPatch.new;
  final LifecyclePatch = module_core.LifecyclePatch.new;
  final LifecyclePatchArgs = module_core.LifecyclePatch.new;
  final LimitRange = module_core.LimitRange.new;
  final LimitRangeArgs = module_core.LimitRange.new;
  final LimitRangeItem = module_core.LimitRangeItem.new;
  final LimitRangeItemArgs = module_core.LimitRangeItem.new;
  final LimitRangeItemPatch = module_core.LimitRangeItemPatch.new;
  final LimitRangeItemPatchArgs = module_core.LimitRangeItemPatch.new;
  final LimitRangeList = module_core.LimitRangeList.new;
  final LimitRangeListArgs = module_core.LimitRangeList.new;
  final LimitRangePatch = module_core.LimitRangePatch.new;
  final LimitRangePatchArgs = module_core.LimitRangePatch.new;
  final LimitRangeSpec = module_core.LimitRangeSpec.new;
  final LimitRangeSpecArgs = module_core.LimitRangeSpec.new;
  final LimitRangeSpecPatch = module_core.LimitRangeSpecPatch.new;
  final LimitRangeSpecPatchArgs = module_core.LimitRangeSpecPatch.new;
  final LinuxContainerUser = module_core.LinuxContainerUser.new;
  final LinuxContainerUserArgs = module_core.LinuxContainerUser.new;
  final LinuxContainerUserPatch = module_core.LinuxContainerUserPatch.new;
  final LinuxContainerUserPatchArgs = module_core.LinuxContainerUserPatch.new;
  final LoadBalancerIngress = module_core.LoadBalancerIngress.new;
  final LoadBalancerIngressArgs = module_core.LoadBalancerIngress.new;
  final LoadBalancerIngressPatch = module_core.LoadBalancerIngressPatch.new;
  final LoadBalancerIngressPatchArgs = module_core.LoadBalancerIngressPatch.new;
  final LoadBalancerStatus = module_core.LoadBalancerStatus.new;
  final LoadBalancerStatusArgs = module_core.LoadBalancerStatus.new;
  final LoadBalancerStatusPatch = module_core.LoadBalancerStatusPatch.new;
  final LoadBalancerStatusPatchArgs = module_core.LoadBalancerStatusPatch.new;
  final LocalObjectReference = module_core.LocalObjectReference.new;
  final LocalObjectReferenceArgs = module_core.LocalObjectReference.new;
  final LocalObjectReferencePatch = module_core.LocalObjectReferencePatch.new;
  final LocalObjectReferencePatchArgs =
      module_core.LocalObjectReferencePatch.new;
  final LocalVolumeSource = module_core.LocalVolumeSource.new;
  final LocalVolumeSourceArgs = module_core.LocalVolumeSource.new;
  final LocalVolumeSourcePatch = module_core.LocalVolumeSourcePatch.new;
  final LocalVolumeSourcePatchArgs = module_core.LocalVolumeSourcePatch.new;
  final ModifyVolumeStatus = module_core.ModifyVolumeStatus.new;
  final ModifyVolumeStatusArgs = module_core.ModifyVolumeStatus.new;
  final ModifyVolumeStatusPatch = module_core.ModifyVolumeStatusPatch.new;
  final ModifyVolumeStatusPatchArgs = module_core.ModifyVolumeStatusPatch.new;
  final NFSVolumeSource = module_core.NFSVolumeSource.new;
  final NFSVolumeSourceArgs = module_core.NFSVolumeSource.new;
  final NFSVolumeSourcePatch = module_core.NFSVolumeSourcePatch.new;
  final NFSVolumeSourcePatchArgs = module_core.NFSVolumeSourcePatch.new;
  final Namespace = module_core.Namespace.new;
  final NamespaceArgs = module_core.Namespace.new;
  final NamespaceCondition = module_core.NamespaceCondition.new;
  final NamespaceConditionArgs = module_core.NamespaceCondition.new;
  final NamespaceConditionPatch = module_core.NamespaceConditionPatch.new;
  final NamespaceConditionPatchArgs = module_core.NamespaceConditionPatch.new;
  final NamespaceList = module_core.NamespaceList.new;
  final NamespaceListArgs = module_core.NamespaceList.new;
  final NamespacePatch = module_core.NamespacePatch.new;
  final NamespacePatchArgs = module_core.NamespacePatch.new;
  final NamespaceSpec = module_core.NamespaceSpec.new;
  final NamespaceSpecArgs = module_core.NamespaceSpec.new;
  final NamespaceSpecPatch = module_core.NamespaceSpecPatch.new;
  final NamespaceSpecPatchArgs = module_core.NamespaceSpecPatch.new;
  final NamespaceStatus = module_core.NamespaceStatus.new;
  final NamespaceStatusArgs = module_core.NamespaceStatus.new;
  final NamespaceStatusPatch = module_core.NamespaceStatusPatch.new;
  final NamespaceStatusPatchArgs = module_core.NamespaceStatusPatch.new;
  final Node = module_core.Node.new;
  final NodeAddress = module_core.NodeAddress.new;
  final NodeAddressArgs = module_core.NodeAddress.new;
  final NodeAddressPatch = module_core.NodeAddressPatch.new;
  final NodeAddressPatchArgs = module_core.NodeAddressPatch.new;
  final NodeAffinity = module_core.NodeAffinity.new;
  final NodeAffinityArgs = module_core.NodeAffinity.new;
  final NodeAffinityPatch = module_core.NodeAffinityPatch.new;
  final NodeAffinityPatchArgs = module_core.NodeAffinityPatch.new;
  final NodeAllocatableMappedResources =
      module_core.NodeAllocatableMappedResources.new;
  final NodeAllocatableMappedResourcesArgs =
      module_core.NodeAllocatableMappedResources.new;
  final NodeAllocatableMappedResourcesPatch =
      module_core.NodeAllocatableMappedResourcesPatch.new;
  final NodeAllocatableMappedResourcesPatchArgs =
      module_core.NodeAllocatableMappedResourcesPatch.new;
  final NodeAllocatableOverheadResources =
      module_core.NodeAllocatableOverheadResources.new;
  final NodeAllocatableOverheadResourcesArgs =
      module_core.NodeAllocatableOverheadResources.new;
  final NodeAllocatableOverheadResourcesPatch =
      module_core.NodeAllocatableOverheadResourcesPatch.new;
  final NodeAllocatableOverheadResourcesPatchArgs =
      module_core.NodeAllocatableOverheadResourcesPatch.new;
  final NodeAllocatableResourceClaimStatus =
      module_core.NodeAllocatableResourceClaimStatus.new;
  final NodeAllocatableResourceClaimStatusArgs =
      module_core.NodeAllocatableResourceClaimStatus.new;
  final NodeAllocatableResourceClaimStatusPatch =
      module_core.NodeAllocatableResourceClaimStatusPatch.new;
  final NodeAllocatableResourceClaimStatusPatchArgs =
      module_core.NodeAllocatableResourceClaimStatusPatch.new;
  final NodeArgs = module_core.Node.new;
  final NodeCondition = module_core.NodeCondition.new;
  final NodeConditionArgs = module_core.NodeCondition.new;
  final NodeConditionPatch = module_core.NodeConditionPatch.new;
  final NodeConditionPatchArgs = module_core.NodeConditionPatch.new;
  final NodeConfigSource = module_core.NodeConfigSource.new;
  final NodeConfigSourceArgs = module_core.NodeConfigSource.new;
  final NodeConfigSourcePatch = module_core.NodeConfigSourcePatch.new;
  final NodeConfigSourcePatchArgs = module_core.NodeConfigSourcePatch.new;
  final NodeConfigStatus = module_core.NodeConfigStatus.new;
  final NodeConfigStatusArgs = module_core.NodeConfigStatus.new;
  final NodeConfigStatusPatch = module_core.NodeConfigStatusPatch.new;
  final NodeConfigStatusPatchArgs = module_core.NodeConfigStatusPatch.new;
  final NodeDaemonEndpoints = module_core.NodeDaemonEndpoints.new;
  final NodeDaemonEndpointsArgs = module_core.NodeDaemonEndpoints.new;
  final NodeDaemonEndpointsPatch = module_core.NodeDaemonEndpointsPatch.new;
  final NodeDaemonEndpointsPatchArgs = module_core.NodeDaemonEndpointsPatch.new;
  final NodeFeatures = module_core.NodeFeatures.new;
  final NodeFeaturesArgs = module_core.NodeFeatures.new;
  final NodeFeaturesPatch = module_core.NodeFeaturesPatch.new;
  final NodeFeaturesPatchArgs = module_core.NodeFeaturesPatch.new;
  final NodeList = module_core.NodeList.new;
  final NodeListArgs = module_core.NodeList.new;
  final NodePatch = module_core.NodePatch.new;
  final NodePatchArgs = module_core.NodePatch.new;
  final NodePodPreemptionPolicy = module_core.NodePodPreemptionPolicy.new;
  final NodePodPreemptionPolicyArgs = module_core.NodePodPreemptionPolicy.new;
  final NodePodPreemptionPolicyPatch =
      module_core.NodePodPreemptionPolicyPatch.new;
  final NodePodPreemptionPolicyPatchArgs =
      module_core.NodePodPreemptionPolicyPatch.new;
  final NodeRuntimeHandler = module_core.NodeRuntimeHandler.new;
  final NodeRuntimeHandlerArgs = module_core.NodeRuntimeHandler.new;
  final NodeRuntimeHandlerFeatures = module_core.NodeRuntimeHandlerFeatures.new;
  final NodeRuntimeHandlerFeaturesArgs =
      module_core.NodeRuntimeHandlerFeatures.new;
  final NodeRuntimeHandlerFeaturesPatch =
      module_core.NodeRuntimeHandlerFeaturesPatch.new;
  final NodeRuntimeHandlerFeaturesPatchArgs =
      module_core.NodeRuntimeHandlerFeaturesPatch.new;
  final NodeRuntimeHandlerPatch = module_core.NodeRuntimeHandlerPatch.new;
  final NodeRuntimeHandlerPatchArgs = module_core.NodeRuntimeHandlerPatch.new;
  final NodeSelector = module_core.NodeSelector.new;
  final NodeSelectorArgs = module_core.NodeSelector.new;
  final NodeSelectorPatch = module_core.NodeSelectorPatch.new;
  final NodeSelectorPatchArgs = module_core.NodeSelectorPatch.new;
  final NodeSelectorRequirement = module_core.NodeSelectorRequirement.new;
  final NodeSelectorRequirementArgs = module_core.NodeSelectorRequirement.new;
  final NodeSelectorRequirementPatch =
      module_core.NodeSelectorRequirementPatch.new;
  final NodeSelectorRequirementPatchArgs =
      module_core.NodeSelectorRequirementPatch.new;
  final NodeSelectorTerm = module_core.NodeSelectorTerm.new;
  final NodeSelectorTermArgs = module_core.NodeSelectorTerm.new;
  final NodeSelectorTermPatch = module_core.NodeSelectorTermPatch.new;
  final NodeSelectorTermPatchArgs = module_core.NodeSelectorTermPatch.new;
  final NodeSpec = module_core.NodeSpec.new;
  final NodeSpecArgs = module_core.NodeSpec.new;
  final NodeSpecPatch = module_core.NodeSpecPatch.new;
  final NodeSpecPatchArgs = module_core.NodeSpecPatch.new;
  final NodeStatus = module_core.NodeStatus.new;
  final NodeStatusArgs = module_core.NodeStatus.new;
  final NodeStatusPatch = module_core.NodeStatusPatch.new;
  final NodeStatusPatchArgs = module_core.NodeStatusPatch.new;
  final NodeSwapStatus = module_core.NodeSwapStatus.new;
  final NodeSwapStatusArgs = module_core.NodeSwapStatus.new;
  final NodeSwapStatusPatch = module_core.NodeSwapStatusPatch.new;
  final NodeSwapStatusPatchArgs = module_core.NodeSwapStatusPatch.new;
  final NodeSystemInfo = module_core.NodeSystemInfo.new;
  final NodeSystemInfoArgs = module_core.NodeSystemInfo.new;
  final NodeSystemInfoPatch = module_core.NodeSystemInfoPatch.new;
  final NodeSystemInfoPatchArgs = module_core.NodeSystemInfoPatch.new;
  final ObjectFieldSelector = module_core.ObjectFieldSelector.new;
  final ObjectFieldSelectorArgs = module_core.ObjectFieldSelector.new;
  final ObjectFieldSelectorPatch = module_core.ObjectFieldSelectorPatch.new;
  final ObjectFieldSelectorPatchArgs = module_core.ObjectFieldSelectorPatch.new;
  final ObjectReference = module_core.ObjectReference.new;
  final ObjectReferenceArgs = module_core.ObjectReference.new;
  final ObjectReferencePatch = module_core.ObjectReferencePatch.new;
  final ObjectReferencePatchArgs = module_core.ObjectReferencePatch.new;
  final PersistentVolume = module_core.PersistentVolume.new;
  final PersistentVolumeArgs = module_core.PersistentVolume.new;
  final PersistentVolumeClaim = module_core.PersistentVolumeClaim.new;
  final PersistentVolumeClaimArgs = module_core.PersistentVolumeClaim.new;
  final PersistentVolumeClaimCondition =
      module_core.PersistentVolumeClaimCondition.new;
  final PersistentVolumeClaimConditionArgs =
      module_core.PersistentVolumeClaimCondition.new;
  final PersistentVolumeClaimConditionPatch =
      module_core.PersistentVolumeClaimConditionPatch.new;
  final PersistentVolumeClaimConditionPatchArgs =
      module_core.PersistentVolumeClaimConditionPatch.new;
  final PersistentVolumeClaimList = module_core.PersistentVolumeClaimList.new;
  final PersistentVolumeClaimListArgs =
      module_core.PersistentVolumeClaimList.new;
  final PersistentVolumeClaimPatch = module_core.PersistentVolumeClaimPatch.new;
  final PersistentVolumeClaimPatchArgs =
      module_core.PersistentVolumeClaimPatch.new;
  final PersistentVolumeClaimSpec = module_core.PersistentVolumeClaimSpec.new;
  final PersistentVolumeClaimSpecArgs =
      module_core.PersistentVolumeClaimSpec.new;
  final PersistentVolumeClaimSpecPatch =
      module_core.PersistentVolumeClaimSpecPatch.new;
  final PersistentVolumeClaimSpecPatchArgs =
      module_core.PersistentVolumeClaimSpecPatch.new;
  final PersistentVolumeClaimStatus =
      module_core.PersistentVolumeClaimStatus.new;
  final PersistentVolumeClaimStatusArgs =
      module_core.PersistentVolumeClaimStatus.new;
  final PersistentVolumeClaimStatusPatch =
      module_core.PersistentVolumeClaimStatusPatch.new;
  final PersistentVolumeClaimStatusPatchArgs =
      module_core.PersistentVolumeClaimStatusPatch.new;
  final PersistentVolumeClaimTemplate =
      module_core.PersistentVolumeClaimTemplate.new;
  final PersistentVolumeClaimTemplateArgs =
      module_core.PersistentVolumeClaimTemplate.new;
  final PersistentVolumeClaimTemplatePatch =
      module_core.PersistentVolumeClaimTemplatePatch.new;
  final PersistentVolumeClaimTemplatePatchArgs =
      module_core.PersistentVolumeClaimTemplatePatch.new;
  final PersistentVolumeClaimVolumeSource =
      module_core.PersistentVolumeClaimVolumeSource.new;
  final PersistentVolumeClaimVolumeSourceArgs =
      module_core.PersistentVolumeClaimVolumeSource.new;
  final PersistentVolumeClaimVolumeSourcePatch =
      module_core.PersistentVolumeClaimVolumeSourcePatch.new;
  final PersistentVolumeClaimVolumeSourcePatchArgs =
      module_core.PersistentVolumeClaimVolumeSourcePatch.new;
  final PersistentVolumeList = module_core.PersistentVolumeList.new;
  final PersistentVolumeListArgs = module_core.PersistentVolumeList.new;
  final PersistentVolumePatch = module_core.PersistentVolumePatch.new;
  final PersistentVolumePatchArgs = module_core.PersistentVolumePatch.new;
  final PersistentVolumeSpec = module_core.PersistentVolumeSpec.new;
  final PersistentVolumeSpecArgs = module_core.PersistentVolumeSpec.new;
  final PersistentVolumeSpecPatch = module_core.PersistentVolumeSpecPatch.new;
  final PersistentVolumeSpecPatchArgs =
      module_core.PersistentVolumeSpecPatch.new;
  final PersistentVolumeStatus = module_core.PersistentVolumeStatus.new;
  final PersistentVolumeStatusArgs = module_core.PersistentVolumeStatus.new;
  final PersistentVolumeStatusPatch =
      module_core.PersistentVolumeStatusPatch.new;
  final PersistentVolumeStatusPatchArgs =
      module_core.PersistentVolumeStatusPatch.new;
  final PhotonPersistentDiskVolumeSource =
      module_core.PhotonPersistentDiskVolumeSource.new;
  final PhotonPersistentDiskVolumeSourceArgs =
      module_core.PhotonPersistentDiskVolumeSource.new;
  final PhotonPersistentDiskVolumeSourcePatch =
      module_core.PhotonPersistentDiskVolumeSourcePatch.new;
  final PhotonPersistentDiskVolumeSourcePatchArgs =
      module_core.PhotonPersistentDiskVolumeSourcePatch.new;
  final Pod = module_core.Pod.new;
  final PodAffinity = module_core.PodAffinity.new;
  final PodAffinityArgs = module_core.PodAffinity.new;
  final PodAffinityPatch = module_core.PodAffinityPatch.new;
  final PodAffinityPatchArgs = module_core.PodAffinityPatch.new;
  final PodAffinityTerm = module_core.PodAffinityTerm.new;
  final PodAffinityTermArgs = module_core.PodAffinityTerm.new;
  final PodAffinityTermPatch = module_core.PodAffinityTermPatch.new;
  final PodAffinityTermPatchArgs = module_core.PodAffinityTermPatch.new;
  final PodAntiAffinity = module_core.PodAntiAffinity.new;
  final PodAntiAffinityArgs = module_core.PodAntiAffinity.new;
  final PodAntiAffinityPatch = module_core.PodAntiAffinityPatch.new;
  final PodAntiAffinityPatchArgs = module_core.PodAntiAffinityPatch.new;
  final PodArgs = module_core.Pod.new;
  final PodCertificateProjection = module_core.PodCertificateProjection.new;
  final PodCertificateProjectionArgs = module_core.PodCertificateProjection.new;
  final PodCertificateProjectionPatch =
      module_core.PodCertificateProjectionPatch.new;
  final PodCertificateProjectionPatchArgs =
      module_core.PodCertificateProjectionPatch.new;
  final PodCondition = module_core.PodCondition.new;
  final PodConditionArgs = module_core.PodCondition.new;
  final PodConditionPatch = module_core.PodConditionPatch.new;
  final PodConditionPatchArgs = module_core.PodConditionPatch.new;
  final PodDNSConfig = module_core.PodDNSConfig.new;
  final PodDNSConfigArgs = module_core.PodDNSConfig.new;
  final PodDNSConfigOption = module_core.PodDNSConfigOption.new;
  final PodDNSConfigOptionArgs = module_core.PodDNSConfigOption.new;
  final PodDNSConfigOptionPatch = module_core.PodDNSConfigOptionPatch.new;
  final PodDNSConfigOptionPatchArgs = module_core.PodDNSConfigOptionPatch.new;
  final PodDNSConfigPatch = module_core.PodDNSConfigPatch.new;
  final PodDNSConfigPatchArgs = module_core.PodDNSConfigPatch.new;
  final PodExtendedResourceClaimStatus =
      module_core.PodExtendedResourceClaimStatus.new;
  final PodExtendedResourceClaimStatusArgs =
      module_core.PodExtendedResourceClaimStatus.new;
  final PodExtendedResourceClaimStatusPatch =
      module_core.PodExtendedResourceClaimStatusPatch.new;
  final PodExtendedResourceClaimStatusPatchArgs =
      module_core.PodExtendedResourceClaimStatusPatch.new;
  final PodIP = module_core.PodIP.new;
  final PodIPArgs = module_core.PodIP.new;
  final PodIPPatch = module_core.PodIPPatch.new;
  final PodIPPatchArgs = module_core.PodIPPatch.new;
  final PodList = module_core.PodList.new;
  final PodListArgs = module_core.PodList.new;
  final PodOS = module_core.PodOS.new;
  final PodOSArgs = module_core.PodOS.new;
  final PodOSPatch = module_core.PodOSPatch.new;
  final PodOSPatchArgs = module_core.PodOSPatch.new;
  final PodPatch = module_core.PodPatch.new;
  final PodPatchArgs = module_core.PodPatch.new;
  final PodReadinessGate = module_core.PodReadinessGate.new;
  final PodReadinessGateArgs = module_core.PodReadinessGate.new;
  final PodReadinessGatePatch = module_core.PodReadinessGatePatch.new;
  final PodReadinessGatePatchArgs = module_core.PodReadinessGatePatch.new;
  final PodResourceClaim = module_core.PodResourceClaim.new;
  final PodResourceClaimArgs = module_core.PodResourceClaim.new;
  final PodResourceClaimPatch = module_core.PodResourceClaimPatch.new;
  final PodResourceClaimPatchArgs = module_core.PodResourceClaimPatch.new;
  final PodResourceClaimStatus = module_core.PodResourceClaimStatus.new;
  final PodResourceClaimStatusArgs = module_core.PodResourceClaimStatus.new;
  final PodResourceClaimStatusPatch =
      module_core.PodResourceClaimStatusPatch.new;
  final PodResourceClaimStatusPatchArgs =
      module_core.PodResourceClaimStatusPatch.new;
  final PodSchedulingGate = module_core.PodSchedulingGate.new;
  final PodSchedulingGateArgs = module_core.PodSchedulingGate.new;
  final PodSchedulingGatePatch = module_core.PodSchedulingGatePatch.new;
  final PodSchedulingGatePatchArgs = module_core.PodSchedulingGatePatch.new;
  final PodSchedulingGroup = module_core.PodSchedulingGroup.new;
  final PodSchedulingGroupArgs = module_core.PodSchedulingGroup.new;
  final PodSchedulingGroupPatch = module_core.PodSchedulingGroupPatch.new;
  final PodSchedulingGroupPatchArgs = module_core.PodSchedulingGroupPatch.new;
  final PodSecurityContext = module_core.PodSecurityContext.new;
  final PodSecurityContextArgs = module_core.PodSecurityContext.new;
  final PodSecurityContextPatch = module_core.PodSecurityContextPatch.new;
  final PodSecurityContextPatchArgs = module_core.PodSecurityContextPatch.new;
  final PodSpec = module_core.PodSpec.new;
  final PodSpecArgs = module_core.PodSpec.new;
  final PodSpecPatch = module_core.PodSpecPatch.new;
  final PodSpecPatchArgs = module_core.PodSpecPatch.new;
  final PodStatus = module_core.PodStatus.new;
  final PodStatusArgs = module_core.PodStatus.new;
  final PodStatusPatch = module_core.PodStatusPatch.new;
  final PodStatusPatchArgs = module_core.PodStatusPatch.new;
  final PodTemplate = module_core.PodTemplate.new;
  final PodTemplateArgs = module_core.PodTemplate.new;
  final PodTemplateList = module_core.PodTemplateList.new;
  final PodTemplateListArgs = module_core.PodTemplateList.new;
  final PodTemplatePatch = module_core.PodTemplatePatch.new;
  final PodTemplatePatchArgs = module_core.PodTemplatePatch.new;
  final PodTemplateSpec = module_core.PodTemplateSpec.new;
  final PodTemplateSpecArgs = module_core.PodTemplateSpec.new;
  final PodTemplateSpecPatch = module_core.PodTemplateSpecPatch.new;
  final PodTemplateSpecPatchArgs = module_core.PodTemplateSpecPatch.new;
  final PodVolumeHealth = module_core.PodVolumeHealth.new;
  final PodVolumeHealthArgs = module_core.PodVolumeHealth.new;
  final PodVolumeHealthPatch = module_core.PodVolumeHealthPatch.new;
  final PodVolumeHealthPatchArgs = module_core.PodVolumeHealthPatch.new;
  final PortStatus = module_core.PortStatus.new;
  final PortStatusArgs = module_core.PortStatus.new;
  final PortStatusPatch = module_core.PortStatusPatch.new;
  final PortStatusPatchArgs = module_core.PortStatusPatch.new;
  final PortworxVolumeSource = module_core.PortworxVolumeSource.new;
  final PortworxVolumeSourceArgs = module_core.PortworxVolumeSource.new;
  final PortworxVolumeSourcePatch = module_core.PortworxVolumeSourcePatch.new;
  final PortworxVolumeSourcePatchArgs =
      module_core.PortworxVolumeSourcePatch.new;
  final PreferredSchedulingTerm = module_core.PreferredSchedulingTerm.new;
  final PreferredSchedulingTermArgs = module_core.PreferredSchedulingTerm.new;
  final PreferredSchedulingTermPatch =
      module_core.PreferredSchedulingTermPatch.new;
  final PreferredSchedulingTermPatchArgs =
      module_core.PreferredSchedulingTermPatch.new;
  final Probe = module_core.Probe.new;
  final ProbeArgs = module_core.Probe.new;
  final ProbePatch = module_core.ProbePatch.new;
  final ProbePatchArgs = module_core.ProbePatch.new;
  final ProjectedVolumeSource = module_core.ProjectedVolumeSource.new;
  final ProjectedVolumeSourceArgs = module_core.ProjectedVolumeSource.new;
  final ProjectedVolumeSourcePatch = module_core.ProjectedVolumeSourcePatch.new;
  final ProjectedVolumeSourcePatchArgs =
      module_core.ProjectedVolumeSourcePatch.new;
  final QuobyteVolumeSource = module_core.QuobyteVolumeSource.new;
  final QuobyteVolumeSourceArgs = module_core.QuobyteVolumeSource.new;
  final QuobyteVolumeSourcePatch = module_core.QuobyteVolumeSourcePatch.new;
  final QuobyteVolumeSourcePatchArgs = module_core.QuobyteVolumeSourcePatch.new;
  final RBDPersistentVolumeSource = module_core.RBDPersistentVolumeSource.new;
  final RBDPersistentVolumeSourceArgs =
      module_core.RBDPersistentVolumeSource.new;
  final RBDPersistentVolumeSourcePatch =
      module_core.RBDPersistentVolumeSourcePatch.new;
  final RBDPersistentVolumeSourcePatchArgs =
      module_core.RBDPersistentVolumeSourcePatch.new;
  final RBDVolumeSource = module_core.RBDVolumeSource.new;
  final RBDVolumeSourceArgs = module_core.RBDVolumeSource.new;
  final RBDVolumeSourcePatch = module_core.RBDVolumeSourcePatch.new;
  final RBDVolumeSourcePatchArgs = module_core.RBDVolumeSourcePatch.new;
  final ReplicationController = module_core.ReplicationController.new;
  final ReplicationControllerArgs = module_core.ReplicationController.new;
  final ReplicationControllerCondition =
      module_core.ReplicationControllerCondition.new;
  final ReplicationControllerConditionArgs =
      module_core.ReplicationControllerCondition.new;
  final ReplicationControllerConditionPatch =
      module_core.ReplicationControllerConditionPatch.new;
  final ReplicationControllerConditionPatchArgs =
      module_core.ReplicationControllerConditionPatch.new;
  final ReplicationControllerList = module_core.ReplicationControllerList.new;
  final ReplicationControllerListArgs =
      module_core.ReplicationControllerList.new;
  final ReplicationControllerPatch = module_core.ReplicationControllerPatch.new;
  final ReplicationControllerPatchArgs =
      module_core.ReplicationControllerPatch.new;
  final ReplicationControllerSpec = module_core.ReplicationControllerSpec.new;
  final ReplicationControllerSpecArgs =
      module_core.ReplicationControllerSpec.new;
  final ReplicationControllerSpecPatch =
      module_core.ReplicationControllerSpecPatch.new;
  final ReplicationControllerSpecPatchArgs =
      module_core.ReplicationControllerSpecPatch.new;
  final ReplicationControllerStatus =
      module_core.ReplicationControllerStatus.new;
  final ReplicationControllerStatusArgs =
      module_core.ReplicationControllerStatus.new;
  final ReplicationControllerStatusPatch =
      module_core.ReplicationControllerStatusPatch.new;
  final ReplicationControllerStatusPatchArgs =
      module_core.ReplicationControllerStatusPatch.new;
  final ResourceClaim = module_core.ResourceClaim.new;
  final ResourceClaimArgs = module_core.ResourceClaim.new;
  final ResourceClaimPatch = module_core.ResourceClaimPatch.new;
  final ResourceClaimPatchArgs = module_core.ResourceClaimPatch.new;
  final ResourceFieldSelector = module_core.ResourceFieldSelector.new;
  final ResourceFieldSelectorArgs = module_core.ResourceFieldSelector.new;
  final ResourceFieldSelectorPatch = module_core.ResourceFieldSelectorPatch.new;
  final ResourceFieldSelectorPatchArgs =
      module_core.ResourceFieldSelectorPatch.new;
  final ResourceHealth = module_core.ResourceHealth.new;
  final ResourceHealthArgs = module_core.ResourceHealth.new;
  final ResourceHealthPatch = module_core.ResourceHealthPatch.new;
  final ResourceHealthPatchArgs = module_core.ResourceHealthPatch.new;
  final ResourceQuota = module_core.ResourceQuota.new;
  final ResourceQuotaArgs = module_core.ResourceQuota.new;
  final ResourceQuotaList = module_core.ResourceQuotaList.new;
  final ResourceQuotaListArgs = module_core.ResourceQuotaList.new;
  final ResourceQuotaPatch = module_core.ResourceQuotaPatch.new;
  final ResourceQuotaPatchArgs = module_core.ResourceQuotaPatch.new;
  final ResourceQuotaSpec = module_core.ResourceQuotaSpec.new;
  final ResourceQuotaSpecArgs = module_core.ResourceQuotaSpec.new;
  final ResourceQuotaSpecPatch = module_core.ResourceQuotaSpecPatch.new;
  final ResourceQuotaSpecPatchArgs = module_core.ResourceQuotaSpecPatch.new;
  final ResourceQuotaStatus = module_core.ResourceQuotaStatus.new;
  final ResourceQuotaStatusArgs = module_core.ResourceQuotaStatus.new;
  final ResourceQuotaStatusPatch = module_core.ResourceQuotaStatusPatch.new;
  final ResourceQuotaStatusPatchArgs = module_core.ResourceQuotaStatusPatch.new;
  final ResourceRequirements = module_core.ResourceRequirements.new;
  final ResourceRequirementsArgs = module_core.ResourceRequirements.new;
  final ResourceRequirementsPatch = module_core.ResourceRequirementsPatch.new;
  final ResourceRequirementsPatchArgs =
      module_core.ResourceRequirementsPatch.new;
  final ResourceStatus = module_core.ResourceStatus.new;
  final ResourceStatusArgs = module_core.ResourceStatus.new;
  final ResourceStatusPatch = module_core.ResourceStatusPatch.new;
  final ResourceStatusPatchArgs = module_core.ResourceStatusPatch.new;
  final SELinuxOptions = module_core.SELinuxOptions.new;
  final SELinuxOptionsArgs = module_core.SELinuxOptions.new;
  final SELinuxOptionsPatch = module_core.SELinuxOptionsPatch.new;
  final SELinuxOptionsPatchArgs = module_core.SELinuxOptionsPatch.new;
  final ScaleIOPersistentVolumeSource =
      module_core.ScaleIOPersistentVolumeSource.new;
  final ScaleIOPersistentVolumeSourceArgs =
      module_core.ScaleIOPersistentVolumeSource.new;
  final ScaleIOPersistentVolumeSourcePatch =
      module_core.ScaleIOPersistentVolumeSourcePatch.new;
  final ScaleIOPersistentVolumeSourcePatchArgs =
      module_core.ScaleIOPersistentVolumeSourcePatch.new;
  final ScaleIOVolumeSource = module_core.ScaleIOVolumeSource.new;
  final ScaleIOVolumeSourceArgs = module_core.ScaleIOVolumeSource.new;
  final ScaleIOVolumeSourcePatch = module_core.ScaleIOVolumeSourcePatch.new;
  final ScaleIOVolumeSourcePatchArgs = module_core.ScaleIOVolumeSourcePatch.new;
  final ScopeSelector = module_core.ScopeSelector.new;
  final ScopeSelectorArgs = module_core.ScopeSelector.new;
  final ScopeSelectorPatch = module_core.ScopeSelectorPatch.new;
  final ScopeSelectorPatchArgs = module_core.ScopeSelectorPatch.new;
  final ScopedResourceSelectorRequirement =
      module_core.ScopedResourceSelectorRequirement.new;
  final ScopedResourceSelectorRequirementArgs =
      module_core.ScopedResourceSelectorRequirement.new;
  final ScopedResourceSelectorRequirementPatch =
      module_core.ScopedResourceSelectorRequirementPatch.new;
  final ScopedResourceSelectorRequirementPatchArgs =
      module_core.ScopedResourceSelectorRequirementPatch.new;
  final SeccompProfile = module_core.SeccompProfile.new;
  final SeccompProfileArgs = module_core.SeccompProfile.new;
  final SeccompProfilePatch = module_core.SeccompProfilePatch.new;
  final SeccompProfilePatchArgs = module_core.SeccompProfilePatch.new;
  final Secret = module_core.Secret.new;
  final SecretArgs = module_core.Secret.new;
  final SecretEnvSource = module_core.SecretEnvSource.new;
  final SecretEnvSourceArgs = module_core.SecretEnvSource.new;
  final SecretEnvSourcePatch = module_core.SecretEnvSourcePatch.new;
  final SecretEnvSourcePatchArgs = module_core.SecretEnvSourcePatch.new;
  final SecretKeySelector = module_core.SecretKeySelector.new;
  final SecretKeySelectorArgs = module_core.SecretKeySelector.new;
  final SecretKeySelectorPatch = module_core.SecretKeySelectorPatch.new;
  final SecretKeySelectorPatchArgs = module_core.SecretKeySelectorPatch.new;
  final SecretList = module_core.SecretList.new;
  final SecretListArgs = module_core.SecretList.new;
  final SecretPatch = module_core.SecretPatch.new;
  final SecretPatchArgs = module_core.SecretPatch.new;
  final SecretProjection = module_core.SecretProjection.new;
  final SecretProjectionArgs = module_core.SecretProjection.new;
  final SecretProjectionPatch = module_core.SecretProjectionPatch.new;
  final SecretProjectionPatchArgs = module_core.SecretProjectionPatch.new;
  final SecretReference = module_core.SecretReference.new;
  final SecretReferenceArgs = module_core.SecretReference.new;
  final SecretReferencePatch = module_core.SecretReferencePatch.new;
  final SecretReferencePatchArgs = module_core.SecretReferencePatch.new;
  final SecretVolumeSource = module_core.SecretVolumeSource.new;
  final SecretVolumeSourceArgs = module_core.SecretVolumeSource.new;
  final SecretVolumeSourcePatch = module_core.SecretVolumeSourcePatch.new;
  final SecretVolumeSourcePatchArgs = module_core.SecretVolumeSourcePatch.new;
  final SecurityContext = module_core.SecurityContext.new;
  final SecurityContextArgs = module_core.SecurityContext.new;
  final SecurityContextPatch = module_core.SecurityContextPatch.new;
  final SecurityContextPatchArgs = module_core.SecurityContextPatch.new;
  final Service = module_core.Service.new;
  final ServiceAccount = module_core.ServiceAccount.new;
  final ServiceAccountArgs = module_core.ServiceAccount.new;
  final ServiceAccountList = module_core.ServiceAccountList.new;
  final ServiceAccountListArgs = module_core.ServiceAccountList.new;
  final ServiceAccountPatch = module_core.ServiceAccountPatch.new;
  final ServiceAccountPatchArgs = module_core.ServiceAccountPatch.new;
  final ServiceAccountTokenProjection =
      module_core.ServiceAccountTokenProjection.new;
  final ServiceAccountTokenProjectionArgs =
      module_core.ServiceAccountTokenProjection.new;
  final ServiceAccountTokenProjectionPatch =
      module_core.ServiceAccountTokenProjectionPatch.new;
  final ServiceAccountTokenProjectionPatchArgs =
      module_core.ServiceAccountTokenProjectionPatch.new;
  final ServiceArgs = module_core.Service.new;
  final ServiceList = module_core.ServiceList.new;
  final ServiceListArgs = module_core.ServiceList.new;
  final ServicePatch = module_core.ServicePatch.new;
  final ServicePatchArgs = module_core.ServicePatch.new;
  final ServicePort = module_core.ServicePort.new;
  final ServicePortArgs = module_core.ServicePort.new;
  final ServicePortPatch = module_core.ServicePortPatch.new;
  final ServicePortPatchArgs = module_core.ServicePortPatch.new;
  final ServiceSpec = module_core.ServiceSpec.new;
  final ServiceSpecArgs = module_core.ServiceSpec.new;
  final ServiceSpecPatch = module_core.ServiceSpecPatch.new;
  final ServiceSpecPatchArgs = module_core.ServiceSpecPatch.new;
  final ServiceSpecType = module_core.ServiceSpecType.values;
  final ServiceStatus = module_core.ServiceStatus.new;
  final ServiceStatusArgs = module_core.ServiceStatus.new;
  final ServiceStatusPatch = module_core.ServiceStatusPatch.new;
  final ServiceStatusPatchArgs = module_core.ServiceStatusPatch.new;
  final SessionAffinityConfig = module_core.SessionAffinityConfig.new;
  final SessionAffinityConfigArgs = module_core.SessionAffinityConfig.new;
  final SessionAffinityConfigPatch = module_core.SessionAffinityConfigPatch.new;
  final SessionAffinityConfigPatchArgs =
      module_core.SessionAffinityConfigPatch.new;
  final SleepAction = module_core.SleepAction.new;
  final SleepActionArgs = module_core.SleepAction.new;
  final SleepActionPatch = module_core.SleepActionPatch.new;
  final SleepActionPatchArgs = module_core.SleepActionPatch.new;
  final StorageOSPersistentVolumeSource =
      module_core.StorageOSPersistentVolumeSource.new;
  final StorageOSPersistentVolumeSourceArgs =
      module_core.StorageOSPersistentVolumeSource.new;
  final StorageOSPersistentVolumeSourcePatch =
      module_core.StorageOSPersistentVolumeSourcePatch.new;
  final StorageOSPersistentVolumeSourcePatchArgs =
      module_core.StorageOSPersistentVolumeSourcePatch.new;
  final StorageOSVolumeSource = module_core.StorageOSVolumeSource.new;
  final StorageOSVolumeSourceArgs = module_core.StorageOSVolumeSource.new;
  final StorageOSVolumeSourcePatch = module_core.StorageOSVolumeSourcePatch.new;
  final StorageOSVolumeSourcePatchArgs =
      module_core.StorageOSVolumeSourcePatch.new;
  final Sysctl = module_core.Sysctl.new;
  final SysctlArgs = module_core.Sysctl.new;
  final SysctlPatch = module_core.SysctlPatch.new;
  final SysctlPatchArgs = module_core.SysctlPatch.new;
  final TCPSocketAction = module_core.TCPSocketAction.new;
  final TCPSocketActionArgs = module_core.TCPSocketAction.new;
  final TCPSocketActionPatch = module_core.TCPSocketActionPatch.new;
  final TCPSocketActionPatchArgs = module_core.TCPSocketActionPatch.new;
  final Taint = module_core.Taint.new;
  final TaintArgs = module_core.Taint.new;
  final TaintPatch = module_core.TaintPatch.new;
  final TaintPatchArgs = module_core.TaintPatch.new;
  final Toleration = module_core.Toleration.new;
  final TolerationArgs = module_core.Toleration.new;
  final TolerationPatch = module_core.TolerationPatch.new;
  final TolerationPatchArgs = module_core.TolerationPatch.new;
  final TopologySelectorLabelRequirement =
      module_core.TopologySelectorLabelRequirement.new;
  final TopologySelectorLabelRequirementArgs =
      module_core.TopologySelectorLabelRequirement.new;
  final TopologySelectorLabelRequirementPatch =
      module_core.TopologySelectorLabelRequirementPatch.new;
  final TopologySelectorLabelRequirementPatchArgs =
      module_core.TopologySelectorLabelRequirementPatch.new;
  final TopologySelectorTerm = module_core.TopologySelectorTerm.new;
  final TopologySelectorTermArgs = module_core.TopologySelectorTerm.new;
  final TopologySelectorTermPatch = module_core.TopologySelectorTermPatch.new;
  final TopologySelectorTermPatchArgs =
      module_core.TopologySelectorTermPatch.new;
  final TopologySpreadConstraint = module_core.TopologySpreadConstraint.new;
  final TopologySpreadConstraintArgs = module_core.TopologySpreadConstraint.new;
  final TopologySpreadConstraintPatch =
      module_core.TopologySpreadConstraintPatch.new;
  final TopologySpreadConstraintPatchArgs =
      module_core.TopologySpreadConstraintPatch.new;
  final TypedLocalObjectReference = module_core.TypedLocalObjectReference.new;
  final TypedLocalObjectReferenceArgs =
      module_core.TypedLocalObjectReference.new;
  final TypedLocalObjectReferencePatch =
      module_core.TypedLocalObjectReferencePatch.new;
  final TypedLocalObjectReferencePatchArgs =
      module_core.TypedLocalObjectReferencePatch.new;
  final TypedObjectReference = module_core.TypedObjectReference.new;
  final TypedObjectReferenceArgs = module_core.TypedObjectReference.new;
  final TypedObjectReferencePatch = module_core.TypedObjectReferencePatch.new;
  final TypedObjectReferencePatchArgs =
      module_core.TypedObjectReferencePatch.new;
  final Volume = module_core.Volume.new;
  final VolumeArgs = module_core.Volume.new;
  final VolumeDevice = module_core.VolumeDevice.new;
  final VolumeDeviceArgs = module_core.VolumeDevice.new;
  final VolumeDevicePatch = module_core.VolumeDevicePatch.new;
  final VolumeDevicePatchArgs = module_core.VolumeDevicePatch.new;
  final VolumeHealthCondition = module_core.VolumeHealthCondition.new;
  final VolumeHealthConditionArgs = module_core.VolumeHealthCondition.new;
  final VolumeHealthConditionPatch = module_core.VolumeHealthConditionPatch.new;
  final VolumeHealthConditionPatchArgs =
      module_core.VolumeHealthConditionPatch.new;
  final VolumeHealthStatus = module_core.VolumeHealthStatus.new;
  final VolumeHealthStatusArgs = module_core.VolumeHealthStatus.new;
  final VolumeHealthStatusPatch = module_core.VolumeHealthStatusPatch.new;
  final VolumeHealthStatusPatchArgs = module_core.VolumeHealthStatusPatch.new;
  final VolumeMount = module_core.VolumeMount.new;
  final VolumeMountArgs = module_core.VolumeMount.new;
  final VolumeMountPatch = module_core.VolumeMountPatch.new;
  final VolumeMountPatchArgs = module_core.VolumeMountPatch.new;
  final VolumeMountStatus = module_core.VolumeMountStatus.new;
  final VolumeMountStatusArgs = module_core.VolumeMountStatus.new;
  final VolumeMountStatusPatch = module_core.VolumeMountStatusPatch.new;
  final VolumeMountStatusPatchArgs = module_core.VolumeMountStatusPatch.new;
  final VolumeNodeAffinity = module_core.VolumeNodeAffinity.new;
  final VolumeNodeAffinityArgs = module_core.VolumeNodeAffinity.new;
  final VolumeNodeAffinityPatch = module_core.VolumeNodeAffinityPatch.new;
  final VolumeNodeAffinityPatchArgs = module_core.VolumeNodeAffinityPatch.new;
  final VolumePatch = module_core.VolumePatch.new;
  final VolumePatchArgs = module_core.VolumePatch.new;
  final VolumeProjection = module_core.VolumeProjection.new;
  final VolumeProjectionArgs = module_core.VolumeProjection.new;
  final VolumeProjectionPatch = module_core.VolumeProjectionPatch.new;
  final VolumeProjectionPatchArgs = module_core.VolumeProjectionPatch.new;
  final VolumeResourceRequirements = module_core.VolumeResourceRequirements.new;
  final VolumeResourceRequirementsArgs =
      module_core.VolumeResourceRequirements.new;
  final VolumeResourceRequirementsPatch =
      module_core.VolumeResourceRequirementsPatch.new;
  final VolumeResourceRequirementsPatchArgs =
      module_core.VolumeResourceRequirementsPatch.new;
  final VolumeStatus = module_core.VolumeStatus.new;
  final VolumeStatusArgs = module_core.VolumeStatus.new;
  final VolumeStatusPatch = module_core.VolumeStatusPatch.new;
  final VolumeStatusPatchArgs = module_core.VolumeStatusPatch.new;
  final VsphereVirtualDiskVolumeSource =
      module_core.VsphereVirtualDiskVolumeSource.new;
  final VsphereVirtualDiskVolumeSourceArgs =
      module_core.VsphereVirtualDiskVolumeSource.new;
  final VsphereVirtualDiskVolumeSourcePatch =
      module_core.VsphereVirtualDiskVolumeSourcePatch.new;
  final VsphereVirtualDiskVolumeSourcePatchArgs =
      module_core.VsphereVirtualDiskVolumeSourcePatch.new;
  final WeightedPodAffinityTerm = module_core.WeightedPodAffinityTerm.new;
  final WeightedPodAffinityTermArgs = module_core.WeightedPodAffinityTerm.new;
  final WeightedPodAffinityTermPatch =
      module_core.WeightedPodAffinityTermPatch.new;
  final WeightedPodAffinityTermPatchArgs =
      module_core.WeightedPodAffinityTermPatch.new;
  final WindowsSecurityContextOptions =
      module_core.WindowsSecurityContextOptions.new;
  final WindowsSecurityContextOptionsArgs =
      module_core.WindowsSecurityContextOptions.new;
  final WindowsSecurityContextOptionsPatch =
      module_core.WindowsSecurityContextOptionsPatch.new;
  final WindowsSecurityContextOptionsPatchArgs =
      module_core.WindowsSecurityContextOptionsPatch.new;
  final WorkloadReference = module_core.WorkloadReference.new;
  final WorkloadReferenceArgs = module_core.WorkloadReference.new;
  final WorkloadReferencePatch = module_core.WorkloadReferencePatch.new;
  final WorkloadReferencePatchArgs = module_core.WorkloadReferencePatch.new;
}

class _DiscoveryK8sIoModuleNamespace {
  _DiscoveryK8sIoModuleNamespace();
  final Endpoint = module_discovery_k8s_io.Endpoint.new;
  final EndpointArgs = module_discovery_k8s_io.Endpoint.new;
  final EndpointConditions = module_discovery_k8s_io.EndpointConditions.new;
  final EndpointConditionsArgs = module_discovery_k8s_io.EndpointConditions.new;
  final EndpointConditionsPatch =
      module_discovery_k8s_io.EndpointConditionsPatch.new;
  final EndpointConditionsPatchArgs =
      module_discovery_k8s_io.EndpointConditionsPatch.new;
  final EndpointHints = module_discovery_k8s_io.EndpointHints.new;
  final EndpointHintsArgs = module_discovery_k8s_io.EndpointHints.new;
  final EndpointHintsPatch = module_discovery_k8s_io.EndpointHintsPatch.new;
  final EndpointHintsPatchArgs = module_discovery_k8s_io.EndpointHintsPatch.new;
  final EndpointPatch = module_discovery_k8s_io.EndpointPatch.new;
  final EndpointPatchArgs = module_discovery_k8s_io.EndpointPatch.new;
  final EndpointPort = module_discovery_k8s_io.EndpointPort.new;
  final EndpointPortArgs = module_discovery_k8s_io.EndpointPort.new;
  final EndpointPortPatch = module_discovery_k8s_io.EndpointPortPatch.new;
  final EndpointPortPatchArgs = module_discovery_k8s_io.EndpointPortPatch.new;
  final EndpointSlice = module_discovery_k8s_io.EndpointSlice.new;
  final EndpointSliceArgs = module_discovery_k8s_io.EndpointSlice.new;
  final EndpointSliceList = module_discovery_k8s_io.EndpointSliceList.new;
  final EndpointSliceListArgs = module_discovery_k8s_io.EndpointSliceList.new;
  final EndpointSlicePatch = module_discovery_k8s_io.EndpointSlicePatch.new;
  final EndpointSlicePatchArgs = module_discovery_k8s_io.EndpointSlicePatch.new;
  final ForNode = module_discovery_k8s_io.ForNode.new;
  final ForNodeArgs = module_discovery_k8s_io.ForNode.new;
  final ForNodePatch = module_discovery_k8s_io.ForNodePatch.new;
  final ForNodePatchArgs = module_discovery_k8s_io.ForNodePatch.new;
  final ForZone = module_discovery_k8s_io.ForZone.new;
  final ForZoneArgs = module_discovery_k8s_io.ForZone.new;
  final ForZonePatch = module_discovery_k8s_io.ForZonePatch.new;
  final ForZonePatchArgs = module_discovery_k8s_io.ForZonePatch.new;
}

class _EventsK8sIoModuleNamespace {
  _EventsK8sIoModuleNamespace();
  final Event = module_events_k8s_io.Event.new;
  final EventArgs = module_events_k8s_io.Event.new;
  final EventList = module_events_k8s_io.EventList.new;
  final EventListArgs = module_events_k8s_io.EventList.new;
  final EventPatch = module_events_k8s_io.EventPatch.new;
  final EventPatchArgs = module_events_k8s_io.EventPatch.new;
  final EventSeries = module_events_k8s_io.EventSeries.new;
  final EventSeriesArgs = module_events_k8s_io.EventSeries.new;
  final EventSeriesPatch = module_events_k8s_io.EventSeriesPatch.new;
  final EventSeriesPatchArgs = module_events_k8s_io.EventSeriesPatch.new;
}

class _ExtensionsModuleNamespace {
  _ExtensionsModuleNamespace();
  final AllowedCSIDriver = module_extensions.AllowedCSIDriver.new;
  final AllowedCSIDriverArgs = module_extensions.AllowedCSIDriver.new;
  final AllowedCSIDriverPatch = module_extensions.AllowedCSIDriverPatch.new;
  final AllowedCSIDriverPatchArgs = module_extensions.AllowedCSIDriverPatch.new;
  final AllowedFlexVolume = module_extensions.AllowedFlexVolume.new;
  final AllowedFlexVolumeArgs = module_extensions.AllowedFlexVolume.new;
  final AllowedFlexVolumePatch = module_extensions.AllowedFlexVolumePatch.new;
  final AllowedFlexVolumePatchArgs =
      module_extensions.AllowedFlexVolumePatch.new;
  final AllowedHostPath = module_extensions.AllowedHostPath.new;
  final AllowedHostPathArgs = module_extensions.AllowedHostPath.new;
  final AllowedHostPathPatch = module_extensions.AllowedHostPathPatch.new;
  final AllowedHostPathPatchArgs = module_extensions.AllowedHostPathPatch.new;
  final DaemonSet = module_extensions.DaemonSet.new;
  final DaemonSetArgs = module_extensions.DaemonSet.new;
  final DaemonSetCondition = module_extensions.DaemonSetCondition.new;
  final DaemonSetConditionArgs = module_extensions.DaemonSetCondition.new;
  final DaemonSetConditionPatch = module_extensions.DaemonSetConditionPatch.new;
  final DaemonSetConditionPatchArgs =
      module_extensions.DaemonSetConditionPatch.new;
  final DaemonSetList = module_extensions.DaemonSetList.new;
  final DaemonSetListArgs = module_extensions.DaemonSetList.new;
  final DaemonSetPatch = module_extensions.DaemonSetPatch.new;
  final DaemonSetPatchArgs = module_extensions.DaemonSetPatch.new;
  final DaemonSetSpec = module_extensions.DaemonSetSpec.new;
  final DaemonSetSpecArgs = module_extensions.DaemonSetSpec.new;
  final DaemonSetSpecPatch = module_extensions.DaemonSetSpecPatch.new;
  final DaemonSetSpecPatchArgs = module_extensions.DaemonSetSpecPatch.new;
  final DaemonSetStatus = module_extensions.DaemonSetStatus.new;
  final DaemonSetStatusArgs = module_extensions.DaemonSetStatus.new;
  final DaemonSetStatusPatch = module_extensions.DaemonSetStatusPatch.new;
  final DaemonSetStatusPatchArgs = module_extensions.DaemonSetStatusPatch.new;
  final DaemonSetUpdateStrategy = module_extensions.DaemonSetUpdateStrategy.new;
  final DaemonSetUpdateStrategyArgs =
      module_extensions.DaemonSetUpdateStrategy.new;
  final DaemonSetUpdateStrategyPatch =
      module_extensions.DaemonSetUpdateStrategyPatch.new;
  final DaemonSetUpdateStrategyPatchArgs =
      module_extensions.DaemonSetUpdateStrategyPatch.new;
  final DeploymentArgs = module_extensions.DeploymentArgs.new;
  final DeploymentCondition = module_extensions.DeploymentCondition.new;
  final DeploymentConditionArgs = module_extensions.DeploymentCondition.new;
  final DeploymentConditionPatch =
      module_extensions.DeploymentConditionPatch.new;
  final DeploymentConditionPatchArgs =
      module_extensions.DeploymentConditionPatch.new;
  final DeploymentList = module_extensions.DeploymentList.new;
  final DeploymentListArgs = module_extensions.DeploymentList.new;
  final DeploymentPatch = module_extensions.DeploymentPatch.new;
  final DeploymentPatchArgs = module_extensions.DeploymentPatch.new;
  final DeploymentRollback = module_extensions.DeploymentRollback.new;
  final DeploymentRollbackArgs = module_extensions.DeploymentRollback.new;
  final DeploymentRollbackPatch = module_extensions.DeploymentRollbackPatch.new;
  final DeploymentRollbackPatchArgs =
      module_extensions.DeploymentRollbackPatch.new;
  final DeploymentSpec = module_extensions.DeploymentSpec.new;
  final DeploymentSpecArgs = module_extensions.DeploymentSpec.new;
  final DeploymentSpecPatch = module_extensions.DeploymentSpecPatch.new;
  final DeploymentSpecPatchArgs = module_extensions.DeploymentSpecPatch.new;
  final DeploymentStatus = module_extensions.DeploymentStatus.new;
  final DeploymentStatusArgs = module_extensions.DeploymentStatus.new;
  final DeploymentStatusPatch = module_extensions.DeploymentStatusPatch.new;
  final DeploymentStatusPatchArgs = module_extensions.DeploymentStatusPatch.new;
  final DeploymentStrategy = module_extensions.DeploymentStrategy.new;
  final DeploymentStrategyArgs = module_extensions.DeploymentStrategy.new;
  final DeploymentStrategyPatch = module_extensions.DeploymentStrategyPatch.new;
  final DeploymentStrategyPatchArgs =
      module_extensions.DeploymentStrategyPatch.new;
  final DeploymentType = module_extensions.DeploymentType.new;
  final DeploymentTypeArgs = module_extensions.DeploymentType.new;
  final FSGroupStrategyOptions = module_extensions.FSGroupStrategyOptions.new;
  final FSGroupStrategyOptionsArgs =
      module_extensions.FSGroupStrategyOptions.new;
  final FSGroupStrategyOptionsPatch =
      module_extensions.FSGroupStrategyOptionsPatch.new;
  final FSGroupStrategyOptionsPatchArgs =
      module_extensions.FSGroupStrategyOptionsPatch.new;
  final HTTPIngressPath = module_extensions.HTTPIngressPath.new;
  final HTTPIngressPathArgs = module_extensions.HTTPIngressPath.new;
  final HTTPIngressPathPatch = module_extensions.HTTPIngressPathPatch.new;
  final HTTPIngressPathPatchArgs = module_extensions.HTTPIngressPathPatch.new;
  final HTTPIngressRuleValue = module_extensions.HTTPIngressRuleValue.new;
  final HTTPIngressRuleValueArgs = module_extensions.HTTPIngressRuleValue.new;
  final HTTPIngressRuleValuePatch =
      module_extensions.HTTPIngressRuleValuePatch.new;
  final HTTPIngressRuleValuePatchArgs =
      module_extensions.HTTPIngressRuleValuePatch.new;
  final HostPortRange = module_extensions.HostPortRange.new;
  final HostPortRangeArgs = module_extensions.HostPortRange.new;
  final HostPortRangePatch = module_extensions.HostPortRangePatch.new;
  final HostPortRangePatchArgs = module_extensions.HostPortRangePatch.new;
  final IDRange = module_extensions.IDRange.new;
  final IDRangeArgs = module_extensions.IDRange.new;
  final IDRangePatch = module_extensions.IDRangePatch.new;
  final IDRangePatchArgs = module_extensions.IDRangePatch.new;
  final IPBlock = module_extensions.IPBlock.new;
  final IPBlockArgs = module_extensions.IPBlock.new;
  final IPBlockPatch = module_extensions.IPBlockPatch.new;
  final IPBlockPatchArgs = module_extensions.IPBlockPatch.new;
  final Ingress = module_extensions.Ingress.new;
  final IngressArgs = module_extensions.Ingress.new;
  final IngressBackend = module_extensions.IngressBackend.new;
  final IngressBackendArgs = module_extensions.IngressBackend.new;
  final IngressBackendPatch = module_extensions.IngressBackendPatch.new;
  final IngressBackendPatchArgs = module_extensions.IngressBackendPatch.new;
  final IngressList = module_extensions.IngressList.new;
  final IngressListArgs = module_extensions.IngressList.new;
  final IngressPatch = module_extensions.IngressPatch.new;
  final IngressPatchArgs = module_extensions.IngressPatch.new;
  final IngressRule = module_extensions.IngressRule.new;
  final IngressRuleArgs = module_extensions.IngressRule.new;
  final IngressRulePatch = module_extensions.IngressRulePatch.new;
  final IngressRulePatchArgs = module_extensions.IngressRulePatch.new;
  final IngressSpec = module_extensions.IngressSpec.new;
  final IngressSpecArgs = module_extensions.IngressSpec.new;
  final IngressSpecPatch = module_extensions.IngressSpecPatch.new;
  final IngressSpecPatchArgs = module_extensions.IngressSpecPatch.new;
  final IngressStatus = module_extensions.IngressStatus.new;
  final IngressStatusArgs = module_extensions.IngressStatus.new;
  final IngressStatusPatch = module_extensions.IngressStatusPatch.new;
  final IngressStatusPatchArgs = module_extensions.IngressStatusPatch.new;
  final IngressTLS = module_extensions.IngressTLS.new;
  final IngressTLSArgs = module_extensions.IngressTLS.new;
  final IngressTLSPatch = module_extensions.IngressTLSPatch.new;
  final IngressTLSPatchArgs = module_extensions.IngressTLSPatch.new;
  final NetworkPolicy = module_extensions.NetworkPolicy.new;
  final NetworkPolicyArgs = module_extensions.NetworkPolicy.new;
  final NetworkPolicyEgressRule = module_extensions.NetworkPolicyEgressRule.new;
  final NetworkPolicyEgressRuleArgs =
      module_extensions.NetworkPolicyEgressRule.new;
  final NetworkPolicyEgressRulePatch =
      module_extensions.NetworkPolicyEgressRulePatch.new;
  final NetworkPolicyEgressRulePatchArgs =
      module_extensions.NetworkPolicyEgressRulePatch.new;
  final NetworkPolicyIngressRule =
      module_extensions.NetworkPolicyIngressRule.new;
  final NetworkPolicyIngressRuleArgs =
      module_extensions.NetworkPolicyIngressRule.new;
  final NetworkPolicyIngressRulePatch =
      module_extensions.NetworkPolicyIngressRulePatch.new;
  final NetworkPolicyIngressRulePatchArgs =
      module_extensions.NetworkPolicyIngressRulePatch.new;
  final NetworkPolicyList = module_extensions.NetworkPolicyList.new;
  final NetworkPolicyListArgs = module_extensions.NetworkPolicyList.new;
  final NetworkPolicyPatch = module_extensions.NetworkPolicyPatch.new;
  final NetworkPolicyPatchArgs = module_extensions.NetworkPolicyPatch.new;
  final NetworkPolicyPeer = module_extensions.NetworkPolicyPeer.new;
  final NetworkPolicyPeerArgs = module_extensions.NetworkPolicyPeer.new;
  final NetworkPolicyPeerPatch = module_extensions.NetworkPolicyPeerPatch.new;
  final NetworkPolicyPeerPatchArgs =
      module_extensions.NetworkPolicyPeerPatch.new;
  final NetworkPolicyPort = module_extensions.NetworkPolicyPort.new;
  final NetworkPolicyPortArgs = module_extensions.NetworkPolicyPort.new;
  final NetworkPolicyPortPatch = module_extensions.NetworkPolicyPortPatch.new;
  final NetworkPolicyPortPatchArgs =
      module_extensions.NetworkPolicyPortPatch.new;
  final NetworkPolicySpec = module_extensions.NetworkPolicySpec.new;
  final NetworkPolicySpecArgs = module_extensions.NetworkPolicySpec.new;
  final NetworkPolicySpecPatch = module_extensions.NetworkPolicySpecPatch.new;
  final NetworkPolicySpecPatchArgs =
      module_extensions.NetworkPolicySpecPatch.new;
  final PodSecurityPolicy = module_extensions.PodSecurityPolicy.new;
  final PodSecurityPolicyArgs = module_extensions.PodSecurityPolicy.new;
  final PodSecurityPolicyList = module_extensions.PodSecurityPolicyList.new;
  final PodSecurityPolicyListArgs = module_extensions.PodSecurityPolicyList.new;
  final PodSecurityPolicyPatch = module_extensions.PodSecurityPolicyPatch.new;
  final PodSecurityPolicyPatchArgs =
      module_extensions.PodSecurityPolicyPatch.new;
  final PodSecurityPolicySpec = module_extensions.PodSecurityPolicySpec.new;
  final PodSecurityPolicySpecArgs = module_extensions.PodSecurityPolicySpec.new;
  final PodSecurityPolicySpecPatch =
      module_extensions.PodSecurityPolicySpecPatch.new;
  final PodSecurityPolicySpecPatchArgs =
      module_extensions.PodSecurityPolicySpecPatch.new;
  final ReplicaSet = module_extensions.ReplicaSet.new;
  final ReplicaSetArgs = module_extensions.ReplicaSet.new;
  final ReplicaSetCondition = module_extensions.ReplicaSetCondition.new;
  final ReplicaSetConditionArgs = module_extensions.ReplicaSetCondition.new;
  final ReplicaSetConditionPatch =
      module_extensions.ReplicaSetConditionPatch.new;
  final ReplicaSetConditionPatchArgs =
      module_extensions.ReplicaSetConditionPatch.new;
  final ReplicaSetList = module_extensions.ReplicaSetList.new;
  final ReplicaSetListArgs = module_extensions.ReplicaSetList.new;
  final ReplicaSetPatch = module_extensions.ReplicaSetPatch.new;
  final ReplicaSetPatchArgs = module_extensions.ReplicaSetPatch.new;
  final ReplicaSetSpec = module_extensions.ReplicaSetSpec.new;
  final ReplicaSetSpecArgs = module_extensions.ReplicaSetSpec.new;
  final ReplicaSetSpecPatch = module_extensions.ReplicaSetSpecPatch.new;
  final ReplicaSetSpecPatchArgs = module_extensions.ReplicaSetSpecPatch.new;
  final ReplicaSetStatus = module_extensions.ReplicaSetStatus.new;
  final ReplicaSetStatusArgs = module_extensions.ReplicaSetStatus.new;
  final ReplicaSetStatusPatch = module_extensions.ReplicaSetStatusPatch.new;
  final ReplicaSetStatusPatchArgs = module_extensions.ReplicaSetStatusPatch.new;
  final RollbackConfig = module_extensions.RollbackConfig.new;
  final RollbackConfigArgs = module_extensions.RollbackConfig.new;
  final RollbackConfigPatch = module_extensions.RollbackConfigPatch.new;
  final RollbackConfigPatchArgs = module_extensions.RollbackConfigPatch.new;
  final RollingUpdateDaemonSet = module_extensions.RollingUpdateDaemonSet.new;
  final RollingUpdateDaemonSetArgs =
      module_extensions.RollingUpdateDaemonSet.new;
  final RollingUpdateDaemonSetPatch =
      module_extensions.RollingUpdateDaemonSetPatch.new;
  final RollingUpdateDaemonSetPatchArgs =
      module_extensions.RollingUpdateDaemonSetPatch.new;
  final RollingUpdateDeployment = module_extensions.RollingUpdateDeployment.new;
  final RollingUpdateDeploymentArgs =
      module_extensions.RollingUpdateDeployment.new;
  final RollingUpdateDeploymentPatch =
      module_extensions.RollingUpdateDeploymentPatch.new;
  final RollingUpdateDeploymentPatchArgs =
      module_extensions.RollingUpdateDeploymentPatch.new;
  final RunAsGroupStrategyOptions =
      module_extensions.RunAsGroupStrategyOptions.new;
  final RunAsGroupStrategyOptionsArgs =
      module_extensions.RunAsGroupStrategyOptions.new;
  final RunAsGroupStrategyOptionsPatch =
      module_extensions.RunAsGroupStrategyOptionsPatch.new;
  final RunAsGroupStrategyOptionsPatchArgs =
      module_extensions.RunAsGroupStrategyOptionsPatch.new;
  final RunAsUserStrategyOptions =
      module_extensions.RunAsUserStrategyOptions.new;
  final RunAsUserStrategyOptionsArgs =
      module_extensions.RunAsUserStrategyOptions.new;
  final RunAsUserStrategyOptionsPatch =
      module_extensions.RunAsUserStrategyOptionsPatch.new;
  final RunAsUserStrategyOptionsPatchArgs =
      module_extensions.RunAsUserStrategyOptionsPatch.new;
  final RuntimeClassStrategyOptions =
      module_extensions.RuntimeClassStrategyOptions.new;
  final RuntimeClassStrategyOptionsArgs =
      module_extensions.RuntimeClassStrategyOptions.new;
  final RuntimeClassStrategyOptionsPatch =
      module_extensions.RuntimeClassStrategyOptionsPatch.new;
  final RuntimeClassStrategyOptionsPatchArgs =
      module_extensions.RuntimeClassStrategyOptionsPatch.new;
  final SELinuxStrategyOptions = module_extensions.SELinuxStrategyOptions.new;
  final SELinuxStrategyOptionsArgs =
      module_extensions.SELinuxStrategyOptions.new;
  final SELinuxStrategyOptionsPatch =
      module_extensions.SELinuxStrategyOptionsPatch.new;
  final SELinuxStrategyOptionsPatchArgs =
      module_extensions.SELinuxStrategyOptionsPatch.new;
  final Scale = module_extensions.Scale.new;
  final ScaleArgs = module_extensions.Scale.new;
  final ScalePatch = module_extensions.ScalePatch.new;
  final ScalePatchArgs = module_extensions.ScalePatch.new;
  final ScaleSpec = module_extensions.ScaleSpec.new;
  final ScaleSpecArgs = module_extensions.ScaleSpec.new;
  final ScaleSpecPatch = module_extensions.ScaleSpecPatch.new;
  final ScaleSpecPatchArgs = module_extensions.ScaleSpecPatch.new;
  final ScaleStatus = module_extensions.ScaleStatus.new;
  final ScaleStatusArgs = module_extensions.ScaleStatus.new;
  final ScaleStatusPatch = module_extensions.ScaleStatusPatch.new;
  final ScaleStatusPatchArgs = module_extensions.ScaleStatusPatch.new;
  final SupplementalGroupsStrategyOptions =
      module_extensions.SupplementalGroupsStrategyOptions.new;
  final SupplementalGroupsStrategyOptionsArgs =
      module_extensions.SupplementalGroupsStrategyOptions.new;
  final SupplementalGroupsStrategyOptionsPatch =
      module_extensions.SupplementalGroupsStrategyOptionsPatch.new;
  final SupplementalGroupsStrategyOptionsPatchArgs =
      module_extensions.SupplementalGroupsStrategyOptionsPatch.new;
}

class _FlowcontrolApiserverK8sIoModuleNamespace {
  _FlowcontrolApiserverK8sIoModuleNamespace();
  final ExemptPriorityLevelConfiguration =
      module_flowcontrol_apiserver_k8s_io.ExemptPriorityLevelConfiguration.new;
  final ExemptPriorityLevelConfigurationArgs =
      module_flowcontrol_apiserver_k8s_io.ExemptPriorityLevelConfiguration.new;
  final ExemptPriorityLevelConfigurationPatch =
      module_flowcontrol_apiserver_k8s_io
          .ExemptPriorityLevelConfigurationPatch
          .new;
  final ExemptPriorityLevelConfigurationPatchArgs =
      module_flowcontrol_apiserver_k8s_io
          .ExemptPriorityLevelConfigurationPatch
          .new;
  final FlowDistinguisherMethod =
      module_flowcontrol_apiserver_k8s_io.FlowDistinguisherMethod.new;
  final FlowDistinguisherMethodArgs =
      module_flowcontrol_apiserver_k8s_io.FlowDistinguisherMethod.new;
  final FlowDistinguisherMethodPatch =
      module_flowcontrol_apiserver_k8s_io.FlowDistinguisherMethodPatch.new;
  final FlowDistinguisherMethodPatchArgs =
      module_flowcontrol_apiserver_k8s_io.FlowDistinguisherMethodPatch.new;
  final FlowSchema = module_flowcontrol_apiserver_k8s_io.FlowSchema.new;
  final FlowSchemaArgs = module_flowcontrol_apiserver_k8s_io.FlowSchema.new;
  final FlowSchemaCondition =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaCondition.new;
  final FlowSchemaConditionArgs =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaCondition.new;
  final FlowSchemaConditionPatch =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaConditionPatch.new;
  final FlowSchemaConditionPatchArgs =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaConditionPatch.new;
  final FlowSchemaList = module_flowcontrol_apiserver_k8s_io.FlowSchemaList.new;
  final FlowSchemaListArgs =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaList.new;
  final FlowSchemaPatch =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaPatch.new;
  final FlowSchemaPatchArgs =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaPatch.new;
  final FlowSchemaSpec = module_flowcontrol_apiserver_k8s_io.FlowSchemaSpec.new;
  final FlowSchemaSpecArgs =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaSpec.new;
  final FlowSchemaSpecPatch =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaSpecPatch.new;
  final FlowSchemaSpecPatchArgs =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaSpecPatch.new;
  final FlowSchemaStatus =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaStatus.new;
  final FlowSchemaStatusArgs =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaStatus.new;
  final FlowSchemaStatusPatch =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaStatusPatch.new;
  final FlowSchemaStatusPatchArgs =
      module_flowcontrol_apiserver_k8s_io.FlowSchemaStatusPatch.new;
  final GroupSubject = module_flowcontrol_apiserver_k8s_io.GroupSubject.new;
  final GroupSubjectArgs = module_flowcontrol_apiserver_k8s_io.GroupSubject.new;
  final GroupSubjectPatch =
      module_flowcontrol_apiserver_k8s_io.GroupSubjectPatch.new;
  final GroupSubjectPatchArgs =
      module_flowcontrol_apiserver_k8s_io.GroupSubjectPatch.new;
  final LimitResponse = module_flowcontrol_apiserver_k8s_io.LimitResponse.new;
  final LimitResponseArgs =
      module_flowcontrol_apiserver_k8s_io.LimitResponse.new;
  final LimitResponsePatch =
      module_flowcontrol_apiserver_k8s_io.LimitResponsePatch.new;
  final LimitResponsePatchArgs =
      module_flowcontrol_apiserver_k8s_io.LimitResponsePatch.new;
  final LimitedPriorityLevelConfiguration =
      module_flowcontrol_apiserver_k8s_io.LimitedPriorityLevelConfiguration.new;
  final LimitedPriorityLevelConfigurationArgs =
      module_flowcontrol_apiserver_k8s_io.LimitedPriorityLevelConfiguration.new;
  final LimitedPriorityLevelConfigurationPatch =
      module_flowcontrol_apiserver_k8s_io
          .LimitedPriorityLevelConfigurationPatch
          .new;
  final LimitedPriorityLevelConfigurationPatchArgs =
      module_flowcontrol_apiserver_k8s_io
          .LimitedPriorityLevelConfigurationPatch
          .new;
  final NonResourcePolicyRule =
      module_flowcontrol_apiserver_k8s_io.NonResourcePolicyRule.new;
  final NonResourcePolicyRuleArgs =
      module_flowcontrol_apiserver_k8s_io.NonResourcePolicyRule.new;
  final NonResourcePolicyRulePatch =
      module_flowcontrol_apiserver_k8s_io.NonResourcePolicyRulePatch.new;
  final NonResourcePolicyRulePatchArgs =
      module_flowcontrol_apiserver_k8s_io.NonResourcePolicyRulePatch.new;
  final PolicyRulesWithSubjects =
      module_flowcontrol_apiserver_k8s_io.PolicyRulesWithSubjects.new;
  final PolicyRulesWithSubjectsArgs =
      module_flowcontrol_apiserver_k8s_io.PolicyRulesWithSubjects.new;
  final PolicyRulesWithSubjectsPatch =
      module_flowcontrol_apiserver_k8s_io.PolicyRulesWithSubjectsPatch.new;
  final PolicyRulesWithSubjectsPatchArgs =
      module_flowcontrol_apiserver_k8s_io.PolicyRulesWithSubjectsPatch.new;
  final PriorityLevelConfiguration =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfiguration.new;
  final PriorityLevelConfigurationArgs =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfiguration.new;
  final PriorityLevelConfigurationCondition =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationCondition
          .new;
  final PriorityLevelConfigurationConditionArgs =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationCondition
          .new;
  final PriorityLevelConfigurationConditionPatch =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationConditionPatch
          .new;
  final PriorityLevelConfigurationConditionPatchArgs =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationConditionPatch
          .new;
  final PriorityLevelConfigurationList =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfigurationList.new;
  final PriorityLevelConfigurationListArgs =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfigurationList.new;
  final PriorityLevelConfigurationPatch =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfigurationPatch.new;
  final PriorityLevelConfigurationPatchArgs =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfigurationPatch.new;
  final PriorityLevelConfigurationReference =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationReference
          .new;
  final PriorityLevelConfigurationReferenceArgs =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationReference
          .new;
  final PriorityLevelConfigurationReferencePatch =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationReferencePatch
          .new;
  final PriorityLevelConfigurationReferencePatchArgs =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationReferencePatch
          .new;
  final PriorityLevelConfigurationSpec =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfigurationSpec.new;
  final PriorityLevelConfigurationSpecArgs =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfigurationSpec.new;
  final PriorityLevelConfigurationSpecPatch =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationSpecPatch
          .new;
  final PriorityLevelConfigurationSpecPatchArgs =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationSpecPatch
          .new;
  final PriorityLevelConfigurationStatus =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfigurationStatus.new;
  final PriorityLevelConfigurationStatusArgs =
      module_flowcontrol_apiserver_k8s_io.PriorityLevelConfigurationStatus.new;
  final PriorityLevelConfigurationStatusPatch =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationStatusPatch
          .new;
  final PriorityLevelConfigurationStatusPatchArgs =
      module_flowcontrol_apiserver_k8s_io
          .PriorityLevelConfigurationStatusPatch
          .new;
  final QueuingConfiguration =
      module_flowcontrol_apiserver_k8s_io.QueuingConfiguration.new;
  final QueuingConfigurationArgs =
      module_flowcontrol_apiserver_k8s_io.QueuingConfiguration.new;
  final QueuingConfigurationPatch =
      module_flowcontrol_apiserver_k8s_io.QueuingConfigurationPatch.new;
  final QueuingConfigurationPatchArgs =
      module_flowcontrol_apiserver_k8s_io.QueuingConfigurationPatch.new;
  final ResourcePolicyRule =
      module_flowcontrol_apiserver_k8s_io.ResourcePolicyRule.new;
  final ResourcePolicyRuleArgs =
      module_flowcontrol_apiserver_k8s_io.ResourcePolicyRule.new;
  final ResourcePolicyRulePatch =
      module_flowcontrol_apiserver_k8s_io.ResourcePolicyRulePatch.new;
  final ResourcePolicyRulePatchArgs =
      module_flowcontrol_apiserver_k8s_io.ResourcePolicyRulePatch.new;
  final ServiceAccountSubject =
      module_flowcontrol_apiserver_k8s_io.ServiceAccountSubject.new;
  final ServiceAccountSubjectArgs =
      module_flowcontrol_apiserver_k8s_io.ServiceAccountSubject.new;
  final ServiceAccountSubjectPatch =
      module_flowcontrol_apiserver_k8s_io.ServiceAccountSubjectPatch.new;
  final ServiceAccountSubjectPatchArgs =
      module_flowcontrol_apiserver_k8s_io.ServiceAccountSubjectPatch.new;
  final Subject = module_flowcontrol_apiserver_k8s_io.Subject.new;
  final SubjectArgs = module_flowcontrol_apiserver_k8s_io.Subject.new;
  final SubjectPatch = module_flowcontrol_apiserver_k8s_io.SubjectPatch.new;
  final SubjectPatchArgs = module_flowcontrol_apiserver_k8s_io.SubjectPatch.new;
  final UserSubject = module_flowcontrol_apiserver_k8s_io.UserSubject.new;
  final UserSubjectArgs = module_flowcontrol_apiserver_k8s_io.UserSubject.new;
  final UserSubjectPatch =
      module_flowcontrol_apiserver_k8s_io.UserSubjectPatch.new;
  final UserSubjectPatchArgs =
      module_flowcontrol_apiserver_k8s_io.UserSubjectPatch.new;
}

class _HelmShModuleNamespace {
  _HelmShModuleNamespace();
  final Chart = module_helm_sh.Chart.new;
  final ChartArgs = module_helm_sh.ChartArgs.new;
  final FetchOpts = module_helm_sh.FetchOpts.new;
  final FetchOptsArgs = module_helm_sh.FetchOpts.new;
  final PostRenderer = module_helm_sh.PostRenderer.new;
  final PostRendererArgs = module_helm_sh.PostRenderer.new;
  final Release = module_helm_sh.Release.new;
  final ReleaseArgs = module_helm_sh.ReleaseArgs.new;
  final ReleaseStatus = module_helm_sh.ReleaseStatus.new;
  final ReleaseStatusArgs = module_helm_sh.ReleaseStatus.new;
  final RepositoryOpts = module_helm_sh.RepositoryOpts.new;
  final RepositoryOptsArgs = module_helm_sh.RepositoryOpts.new;
}

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final HelmReleaseSettings = module_index.HelmReleaseSettings.new;
  final HelmReleaseSettingsArgs = module_index.HelmReleaseSettings.new;
  final KubeClientSettings = module_index.KubeClientSettings.new;
  final KubeClientSettingsArgs = module_index.KubeClientSettings.new;
}

class _KustomizeModuleNamespace {
  _KustomizeModuleNamespace();
  final Directory = module_kustomize.Directory.new;
  final DirectoryArgs = module_kustomize.DirectoryArgs.new;
}

class _LifecycleK8sIoModuleNamespace {
  _LifecycleK8sIoModuleNamespace();
  final Eviction = module_lifecycle_k8s_io.Eviction.new;
  final EvictionArgs = module_lifecycle_k8s_io.Eviction.new;
  final EvictionList = module_lifecycle_k8s_io.EvictionList.new;
  final EvictionListArgs = module_lifecycle_k8s_io.EvictionList.new;
  final EvictionPatch = module_lifecycle_k8s_io.EvictionPatch.new;
  final EvictionPatchArgs = module_lifecycle_k8s_io.EvictionPatch.new;
  final EvictionPodReference = module_lifecycle_k8s_io.EvictionPodReference.new;
  final EvictionPodReferenceArgs =
      module_lifecycle_k8s_io.EvictionPodReference.new;
  final EvictionPodReferencePatch =
      module_lifecycle_k8s_io.EvictionPodReferencePatch.new;
  final EvictionPodReferencePatchArgs =
      module_lifecycle_k8s_io.EvictionPodReferencePatch.new;
  final EvictionRequest = module_lifecycle_k8s_io.EvictionRequest.new;
  final EvictionRequestArgs = module_lifecycle_k8s_io.EvictionRequest.new;
  final EvictionRequestList = module_lifecycle_k8s_io.EvictionRequestList.new;
  final EvictionRequestListArgs =
      module_lifecycle_k8s_io.EvictionRequestList.new;
  final EvictionRequestPatch = module_lifecycle_k8s_io.EvictionRequestPatch.new;
  final EvictionRequestPatchArgs =
      module_lifecycle_k8s_io.EvictionRequestPatch.new;
  final EvictionRequestPodReference =
      module_lifecycle_k8s_io.EvictionRequestPodReference.new;
  final EvictionRequestPodReferenceArgs =
      module_lifecycle_k8s_io.EvictionRequestPodReference.new;
  final EvictionRequestPodReferencePatch =
      module_lifecycle_k8s_io.EvictionRequestPodReferencePatch.new;
  final EvictionRequestPodReferencePatchArgs =
      module_lifecycle_k8s_io.EvictionRequestPodReferencePatch.new;
  final EvictionRequestSpec = module_lifecycle_k8s_io.EvictionRequestSpec.new;
  final EvictionRequestSpecArgs =
      module_lifecycle_k8s_io.EvictionRequestSpec.new;
  final EvictionRequestSpecPatch =
      module_lifecycle_k8s_io.EvictionRequestSpecPatch.new;
  final EvictionRequestSpecPatchArgs =
      module_lifecycle_k8s_io.EvictionRequestSpecPatch.new;
  final EvictionRequestStatus =
      module_lifecycle_k8s_io.EvictionRequestStatus.new;
  final EvictionRequestStatusArgs =
      module_lifecycle_k8s_io.EvictionRequestStatus.new;
  final EvictionRequestStatusPatch =
      module_lifecycle_k8s_io.EvictionRequestStatusPatch.new;
  final EvictionRequestStatusPatchArgs =
      module_lifecycle_k8s_io.EvictionRequestStatusPatch.new;
  final EvictionRequestTarget =
      module_lifecycle_k8s_io.EvictionRequestTarget.new;
  final EvictionRequestTargetArgs =
      module_lifecycle_k8s_io.EvictionRequestTarget.new;
  final EvictionRequestTargetPatch =
      module_lifecycle_k8s_io.EvictionRequestTargetPatch.new;
  final EvictionRequestTargetPatchArgs =
      module_lifecycle_k8s_io.EvictionRequestTargetPatch.new;
  final EvictionSpec = module_lifecycle_k8s_io.EvictionSpec.new;
  final EvictionSpecArgs = module_lifecycle_k8s_io.EvictionSpec.new;
  final EvictionSpecPatch = module_lifecycle_k8s_io.EvictionSpecPatch.new;
  final EvictionSpecPatchArgs = module_lifecycle_k8s_io.EvictionSpecPatch.new;
  final EvictionStatus = module_lifecycle_k8s_io.EvictionStatus.new;
  final EvictionStatusArgs = module_lifecycle_k8s_io.EvictionStatus.new;
  final EvictionStatusPatch = module_lifecycle_k8s_io.EvictionStatusPatch.new;
  final EvictionStatusPatchArgs =
      module_lifecycle_k8s_io.EvictionStatusPatch.new;
  final EvictionTarget = module_lifecycle_k8s_io.EvictionTarget.new;
  final EvictionTargetArgs = module_lifecycle_k8s_io.EvictionTarget.new;
  final EvictionTargetPatch = module_lifecycle_k8s_io.EvictionTargetPatch.new;
  final EvictionTargetPatchArgs =
      module_lifecycle_k8s_io.EvictionTargetPatch.new;
  final Requester = module_lifecycle_k8s_io.Requester.new;
  final RequesterArgs = module_lifecycle_k8s_io.Requester.new;
  final RequesterPatch = module_lifecycle_k8s_io.RequesterPatch.new;
  final RequesterPatchArgs = module_lifecycle_k8s_io.RequesterPatch.new;
  final ResponderStatus = module_lifecycle_k8s_io.ResponderStatus.new;
  final ResponderStatusArgs = module_lifecycle_k8s_io.ResponderStatus.new;
  final ResponderStatusPatch = module_lifecycle_k8s_io.ResponderStatusPatch.new;
  final ResponderStatusPatchArgs =
      module_lifecycle_k8s_io.ResponderStatusPatch.new;
  final TargetResponder = module_lifecycle_k8s_io.TargetResponder.new;
  final TargetResponderArgs = module_lifecycle_k8s_io.TargetResponder.new;
  final TargetResponderPatch = module_lifecycle_k8s_io.TargetResponderPatch.new;
  final TargetResponderPatchArgs =
      module_lifecycle_k8s_io.TargetResponderPatch.new;
}

class _MetaModuleNamespace {
  _MetaModuleNamespace();
  final APIGroup = module_meta.APIGroup.new;
  final APIGroupArgs = module_meta.APIGroup.new;
  final APIGroupList = module_meta.APIGroupList.new;
  final APIGroupListArgs = module_meta.APIGroupList.new;
  final APIGroupPatch = module_meta.APIGroupPatch.new;
  final APIGroupPatchArgs = module_meta.APIGroupPatch.new;
  final APIResource = module_meta.APIResource.new;
  final APIResourceArgs = module_meta.APIResource.new;
  final APIResourceList = module_meta.APIResourceList.new;
  final APIResourceListArgs = module_meta.APIResourceList.new;
  final APIResourcePatch = module_meta.APIResourcePatch.new;
  final APIResourcePatchArgs = module_meta.APIResourcePatch.new;
  final APIVersions = module_meta.APIVersions.new;
  final APIVersionsArgs = module_meta.APIVersions.new;
  final APIVersionsPatch = module_meta.APIVersionsPatch.new;
  final APIVersionsPatchArgs = module_meta.APIVersionsPatch.new;
  final Condition = module_meta.Condition.new;
  final ConditionArgs = module_meta.Condition.new;
  final ConditionPatch = module_meta.ConditionPatch.new;
  final ConditionPatchArgs = module_meta.ConditionPatch.new;
  final DeleteOptions = module_meta.DeleteOptions.new;
  final DeleteOptionsArgs = module_meta.DeleteOptions.new;
  final DeleteOptionsPatch = module_meta.DeleteOptionsPatch.new;
  final DeleteOptionsPatchArgs = module_meta.DeleteOptionsPatch.new;
  final FieldSelectorRequirement = module_meta.FieldSelectorRequirement.new;
  final FieldSelectorRequirementArgs = module_meta.FieldSelectorRequirement.new;
  final FieldSelectorRequirementPatch =
      module_meta.FieldSelectorRequirementPatch.new;
  final FieldSelectorRequirementPatchArgs =
      module_meta.FieldSelectorRequirementPatch.new;
  final GroupResource = module_meta.GroupResource.new;
  final GroupResourceArgs = module_meta.GroupResource.new;
  final GroupResourcePatch = module_meta.GroupResourcePatch.new;
  final GroupResourcePatchArgs = module_meta.GroupResourcePatch.new;
  final GroupVersionForDiscovery = module_meta.GroupVersionForDiscovery.new;
  final GroupVersionForDiscoveryArgs = module_meta.GroupVersionForDiscovery.new;
  final GroupVersionForDiscoveryPatch =
      module_meta.GroupVersionForDiscoveryPatch.new;
  final GroupVersionForDiscoveryPatchArgs =
      module_meta.GroupVersionForDiscoveryPatch.new;
  final LabelSelector = module_meta.LabelSelector.new;
  final LabelSelectorArgs = module_meta.LabelSelector.new;
  final LabelSelectorPatch = module_meta.LabelSelectorPatch.new;
  final LabelSelectorPatchArgs = module_meta.LabelSelectorPatch.new;
  final LabelSelectorRequirement = module_meta.LabelSelectorRequirement.new;
  final LabelSelectorRequirementArgs = module_meta.LabelSelectorRequirement.new;
  final LabelSelectorRequirementPatch =
      module_meta.LabelSelectorRequirementPatch.new;
  final LabelSelectorRequirementPatchArgs =
      module_meta.LabelSelectorRequirementPatch.new;
  final ListMeta = module_meta.ListMeta.new;
  final ListMetaArgs = module_meta.ListMeta.new;
  final ListMetaPatch = module_meta.ListMetaPatch.new;
  final ListMetaPatchArgs = module_meta.ListMetaPatch.new;
  final ManagedFieldsEntry = module_meta.ManagedFieldsEntry.new;
  final ManagedFieldsEntryArgs = module_meta.ManagedFieldsEntry.new;
  final ManagedFieldsEntryPatch = module_meta.ManagedFieldsEntryPatch.new;
  final ManagedFieldsEntryPatchArgs = module_meta.ManagedFieldsEntryPatch.new;
  final ObjectMeta = module_meta.ObjectMeta.new;
  final ObjectMetaArgs = module_meta.ObjectMeta.new;
  final ObjectMetaPatch = module_meta.ObjectMetaPatch.new;
  final ObjectMetaPatchArgs = module_meta.ObjectMetaPatch.new;
  final OwnerReference = module_meta.OwnerReference.new;
  final OwnerReferenceArgs = module_meta.OwnerReference.new;
  final OwnerReferencePatch = module_meta.OwnerReferencePatch.new;
  final OwnerReferencePatchArgs = module_meta.OwnerReferencePatch.new;
  final Preconditions = module_meta.Preconditions.new;
  final PreconditionsArgs = module_meta.Preconditions.new;
  final PreconditionsPatch = module_meta.PreconditionsPatch.new;
  final PreconditionsPatchArgs = module_meta.PreconditionsPatch.new;
  final ServerAddressByClientCIDR = module_meta.ServerAddressByClientCIDR.new;
  final ServerAddressByClientCIDRArgs =
      module_meta.ServerAddressByClientCIDR.new;
  final ServerAddressByClientCIDRPatch =
      module_meta.ServerAddressByClientCIDRPatch.new;
  final ServerAddressByClientCIDRPatchArgs =
      module_meta.ServerAddressByClientCIDRPatch.new;
  final ShardInfo = module_meta.ShardInfo.new;
  final ShardInfoArgs = module_meta.ShardInfo.new;
  final ShardInfoPatch = module_meta.ShardInfoPatch.new;
  final ShardInfoPatchArgs = module_meta.ShardInfoPatch.new;
  final Status = module_meta.Status.new;
  final StatusArgs = module_meta.Status.new;
  final StatusCause = module_meta.StatusCause.new;
  final StatusCauseArgs = module_meta.StatusCause.new;
  final StatusCausePatch = module_meta.StatusCausePatch.new;
  final StatusCausePatchArgs = module_meta.StatusCausePatch.new;
  final StatusDetails = module_meta.StatusDetails.new;
  final StatusDetailsArgs = module_meta.StatusDetails.new;
  final StatusDetailsPatch = module_meta.StatusDetailsPatch.new;
  final StatusDetailsPatchArgs = module_meta.StatusDetailsPatch.new;
  final StatusPatch = module_meta.StatusPatch.new;
  final StatusPatchArgs = module_meta.StatusPatch.new;
  final WatchEvent = module_meta.WatchEvent.new;
  final WatchEventArgs = module_meta.WatchEvent.new;
  final WatchEventPatch = module_meta.WatchEventPatch.new;
  final WatchEventPatchArgs = module_meta.WatchEventPatch.new;
}

class _NetworkingK8sIoModuleNamespace {
  _NetworkingK8sIoModuleNamespace();
  final ClusterCIDR = module_networking_k8s_io.ClusterCIDR.new;
  final ClusterCIDRArgs = module_networking_k8s_io.ClusterCIDR.new;
  final ClusterCIDRList = module_networking_k8s_io.ClusterCIDRList.new;
  final ClusterCIDRListArgs = module_networking_k8s_io.ClusterCIDRList.new;
  final ClusterCIDRPatch = module_networking_k8s_io.ClusterCIDRPatch.new;
  final ClusterCIDRPatchArgs = module_networking_k8s_io.ClusterCIDRPatch.new;
  final ClusterCIDRSpec = module_networking_k8s_io.ClusterCIDRSpec.new;
  final ClusterCIDRSpecArgs = module_networking_k8s_io.ClusterCIDRSpec.new;
  final ClusterCIDRSpecPatch =
      module_networking_k8s_io.ClusterCIDRSpecPatch.new;
  final ClusterCIDRSpecPatchArgs =
      module_networking_k8s_io.ClusterCIDRSpecPatch.new;
  final HTTPIngressPath = module_networking_k8s_io.HTTPIngressPath.new;
  final HTTPIngressPathArgs = module_networking_k8s_io.HTTPIngressPath.new;
  final HTTPIngressPathPatch =
      module_networking_k8s_io.HTTPIngressPathPatch.new;
  final HTTPIngressPathPatchArgs =
      module_networking_k8s_io.HTTPIngressPathPatch.new;
  final HTTPIngressRuleValue =
      module_networking_k8s_io.HTTPIngressRuleValue.new;
  final HTTPIngressRuleValueArgs =
      module_networking_k8s_io.HTTPIngressRuleValue.new;
  final HTTPIngressRuleValuePatch =
      module_networking_k8s_io.HTTPIngressRuleValuePatch.new;
  final HTTPIngressRuleValuePatchArgs =
      module_networking_k8s_io.HTTPIngressRuleValuePatch.new;
  final IPAddress = module_networking_k8s_io.IPAddress.new;
  final IPAddressArgs = module_networking_k8s_io.IPAddress.new;
  final IPAddressList = module_networking_k8s_io.IPAddressList.new;
  final IPAddressListArgs = module_networking_k8s_io.IPAddressList.new;
  final IPAddressPatch = module_networking_k8s_io.IPAddressPatch.new;
  final IPAddressPatchArgs = module_networking_k8s_io.IPAddressPatch.new;
  final IPAddressSpec = module_networking_k8s_io.IPAddressSpec.new;
  final IPAddressSpecArgs = module_networking_k8s_io.IPAddressSpec.new;
  final IPAddressSpecPatch = module_networking_k8s_io.IPAddressSpecPatch.new;
  final IPAddressSpecPatchArgs =
      module_networking_k8s_io.IPAddressSpecPatch.new;
  final IPBlock = module_networking_k8s_io.IPBlock.new;
  final IPBlockArgs = module_networking_k8s_io.IPBlock.new;
  final IPBlockPatch = module_networking_k8s_io.IPBlockPatch.new;
  final IPBlockPatchArgs = module_networking_k8s_io.IPBlockPatch.new;
  final Ingress = module_networking_k8s_io.Ingress.new;
  final IngressArgs = module_networking_k8s_io.Ingress.new;
  final IngressBackend = module_networking_k8s_io.IngressBackend.new;
  final IngressBackendArgs = module_networking_k8s_io.IngressBackend.new;
  final IngressBackendPatch = module_networking_k8s_io.IngressBackendPatch.new;
  final IngressBackendPatchArgs =
      module_networking_k8s_io.IngressBackendPatch.new;
  final IngressClass = module_networking_k8s_io.IngressClass.new;
  final IngressClassArgs = module_networking_k8s_io.IngressClass.new;
  final IngressClassList = module_networking_k8s_io.IngressClassList.new;
  final IngressClassListArgs = module_networking_k8s_io.IngressClassList.new;
  final IngressClassParametersReference =
      module_networking_k8s_io.IngressClassParametersReference.new;
  final IngressClassParametersReferenceArgs =
      module_networking_k8s_io.IngressClassParametersReference.new;
  final IngressClassParametersReferencePatch =
      module_networking_k8s_io.IngressClassParametersReferencePatch.new;
  final IngressClassParametersReferencePatchArgs =
      module_networking_k8s_io.IngressClassParametersReferencePatch.new;
  final IngressClassPatch = module_networking_k8s_io.IngressClassPatch.new;
  final IngressClassPatchArgs = module_networking_k8s_io.IngressClassPatch.new;
  final IngressClassSpec = module_networking_k8s_io.IngressClassSpec.new;
  final IngressClassSpecArgs = module_networking_k8s_io.IngressClassSpec.new;
  final IngressClassSpecPatch =
      module_networking_k8s_io.IngressClassSpecPatch.new;
  final IngressClassSpecPatchArgs =
      module_networking_k8s_io.IngressClassSpecPatch.new;
  final IngressList = module_networking_k8s_io.IngressList.new;
  final IngressListArgs = module_networking_k8s_io.IngressList.new;
  final IngressLoadBalancerIngress =
      module_networking_k8s_io.IngressLoadBalancerIngress.new;
  final IngressLoadBalancerIngressArgs =
      module_networking_k8s_io.IngressLoadBalancerIngress.new;
  final IngressLoadBalancerIngressPatch =
      module_networking_k8s_io.IngressLoadBalancerIngressPatch.new;
  final IngressLoadBalancerIngressPatchArgs =
      module_networking_k8s_io.IngressLoadBalancerIngressPatch.new;
  final IngressLoadBalancerStatus =
      module_networking_k8s_io.IngressLoadBalancerStatus.new;
  final IngressLoadBalancerStatusArgs =
      module_networking_k8s_io.IngressLoadBalancerStatus.new;
  final IngressLoadBalancerStatusPatch =
      module_networking_k8s_io.IngressLoadBalancerStatusPatch.new;
  final IngressLoadBalancerStatusPatchArgs =
      module_networking_k8s_io.IngressLoadBalancerStatusPatch.new;
  final IngressPatch = module_networking_k8s_io.IngressPatch.new;
  final IngressPatchArgs = module_networking_k8s_io.IngressPatch.new;
  final IngressPortStatus = module_networking_k8s_io.IngressPortStatus.new;
  final IngressPortStatusArgs = module_networking_k8s_io.IngressPortStatus.new;
  final IngressPortStatusPatch =
      module_networking_k8s_io.IngressPortStatusPatch.new;
  final IngressPortStatusPatchArgs =
      module_networking_k8s_io.IngressPortStatusPatch.new;
  final IngressRule = module_networking_k8s_io.IngressRule.new;
  final IngressRuleArgs = module_networking_k8s_io.IngressRule.new;
  final IngressRulePatch = module_networking_k8s_io.IngressRulePatch.new;
  final IngressRulePatchArgs = module_networking_k8s_io.IngressRulePatch.new;
  final IngressServiceBackend =
      module_networking_k8s_io.IngressServiceBackend.new;
  final IngressServiceBackendArgs =
      module_networking_k8s_io.IngressServiceBackend.new;
  final IngressServiceBackendPatch =
      module_networking_k8s_io.IngressServiceBackendPatch.new;
  final IngressServiceBackendPatchArgs =
      module_networking_k8s_io.IngressServiceBackendPatch.new;
  final IngressSpec = module_networking_k8s_io.IngressSpec.new;
  final IngressSpecArgs = module_networking_k8s_io.IngressSpec.new;
  final IngressSpecPatch = module_networking_k8s_io.IngressSpecPatch.new;
  final IngressSpecPatchArgs = module_networking_k8s_io.IngressSpecPatch.new;
  final IngressStatus = module_networking_k8s_io.IngressStatus.new;
  final IngressStatusArgs = module_networking_k8s_io.IngressStatus.new;
  final IngressStatusPatch = module_networking_k8s_io.IngressStatusPatch.new;
  final IngressStatusPatchArgs =
      module_networking_k8s_io.IngressStatusPatch.new;
  final IngressTLS = module_networking_k8s_io.IngressTLS.new;
  final IngressTLSArgs = module_networking_k8s_io.IngressTLS.new;
  final IngressTLSPatch = module_networking_k8s_io.IngressTLSPatch.new;
  final IngressTLSPatchArgs = module_networking_k8s_io.IngressTLSPatch.new;
  final NetworkPolicy = module_networking_k8s_io.NetworkPolicy.new;
  final NetworkPolicyArgs = module_networking_k8s_io.NetworkPolicy.new;
  final NetworkPolicyEgressRule =
      module_networking_k8s_io.NetworkPolicyEgressRule.new;
  final NetworkPolicyEgressRuleArgs =
      module_networking_k8s_io.NetworkPolicyEgressRule.new;
  final NetworkPolicyEgressRulePatch =
      module_networking_k8s_io.NetworkPolicyEgressRulePatch.new;
  final NetworkPolicyEgressRulePatchArgs =
      module_networking_k8s_io.NetworkPolicyEgressRulePatch.new;
  final NetworkPolicyIngressRule =
      module_networking_k8s_io.NetworkPolicyIngressRule.new;
  final NetworkPolicyIngressRuleArgs =
      module_networking_k8s_io.NetworkPolicyIngressRule.new;
  final NetworkPolicyIngressRulePatch =
      module_networking_k8s_io.NetworkPolicyIngressRulePatch.new;
  final NetworkPolicyIngressRulePatchArgs =
      module_networking_k8s_io.NetworkPolicyIngressRulePatch.new;
  final NetworkPolicyList = module_networking_k8s_io.NetworkPolicyList.new;
  final NetworkPolicyListArgs = module_networking_k8s_io.NetworkPolicyList.new;
  final NetworkPolicyPatch = module_networking_k8s_io.NetworkPolicyPatch.new;
  final NetworkPolicyPatchArgs =
      module_networking_k8s_io.NetworkPolicyPatch.new;
  final NetworkPolicyPeer = module_networking_k8s_io.NetworkPolicyPeer.new;
  final NetworkPolicyPeerArgs = module_networking_k8s_io.NetworkPolicyPeer.new;
  final NetworkPolicyPeerPatch =
      module_networking_k8s_io.NetworkPolicyPeerPatch.new;
  final NetworkPolicyPeerPatchArgs =
      module_networking_k8s_io.NetworkPolicyPeerPatch.new;
  final NetworkPolicyPort = module_networking_k8s_io.NetworkPolicyPort.new;
  final NetworkPolicyPortArgs = module_networking_k8s_io.NetworkPolicyPort.new;
  final NetworkPolicyPortPatch =
      module_networking_k8s_io.NetworkPolicyPortPatch.new;
  final NetworkPolicyPortPatchArgs =
      module_networking_k8s_io.NetworkPolicyPortPatch.new;
  final NetworkPolicySpec = module_networking_k8s_io.NetworkPolicySpec.new;
  final NetworkPolicySpecArgs = module_networking_k8s_io.NetworkPolicySpec.new;
  final NetworkPolicySpecPatch =
      module_networking_k8s_io.NetworkPolicySpecPatch.new;
  final NetworkPolicySpecPatchArgs =
      module_networking_k8s_io.NetworkPolicySpecPatch.new;
  final NetworkPolicyStatus = module_networking_k8s_io.NetworkPolicyStatus.new;
  final NetworkPolicyStatusArgs =
      module_networking_k8s_io.NetworkPolicyStatus.new;
  final NetworkPolicyStatusPatch =
      module_networking_k8s_io.NetworkPolicyStatusPatch.new;
  final NetworkPolicyStatusPatchArgs =
      module_networking_k8s_io.NetworkPolicyStatusPatch.new;
  final ParentReference = module_networking_k8s_io.ParentReference.new;
  final ParentReferenceArgs = module_networking_k8s_io.ParentReference.new;
  final ParentReferencePatch =
      module_networking_k8s_io.ParentReferencePatch.new;
  final ParentReferencePatchArgs =
      module_networking_k8s_io.ParentReferencePatch.new;
  final ServiceBackendPort = module_networking_k8s_io.ServiceBackendPort.new;
  final ServiceBackendPortArgs =
      module_networking_k8s_io.ServiceBackendPort.new;
  final ServiceBackendPortPatch =
      module_networking_k8s_io.ServiceBackendPortPatch.new;
  final ServiceBackendPortPatchArgs =
      module_networking_k8s_io.ServiceBackendPortPatch.new;
  final ServiceCIDR = module_networking_k8s_io.ServiceCIDR.new;
  final ServiceCIDRArgs = module_networking_k8s_io.ServiceCIDR.new;
  final ServiceCIDRList = module_networking_k8s_io.ServiceCIDRList.new;
  final ServiceCIDRListArgs = module_networking_k8s_io.ServiceCIDRList.new;
  final ServiceCIDRPatch = module_networking_k8s_io.ServiceCIDRPatch.new;
  final ServiceCIDRPatchArgs = module_networking_k8s_io.ServiceCIDRPatch.new;
  final ServiceCIDRSpec = module_networking_k8s_io.ServiceCIDRSpec.new;
  final ServiceCIDRSpecArgs = module_networking_k8s_io.ServiceCIDRSpec.new;
  final ServiceCIDRSpecPatch =
      module_networking_k8s_io.ServiceCIDRSpecPatch.new;
  final ServiceCIDRSpecPatchArgs =
      module_networking_k8s_io.ServiceCIDRSpecPatch.new;
  final ServiceCIDRStatus = module_networking_k8s_io.ServiceCIDRStatus.new;
  final ServiceCIDRStatusArgs = module_networking_k8s_io.ServiceCIDRStatus.new;
  final ServiceCIDRStatusPatch =
      module_networking_k8s_io.ServiceCIDRStatusPatch.new;
  final ServiceCIDRStatusPatchArgs =
      module_networking_k8s_io.ServiceCIDRStatusPatch.new;
}

class _NodeK8sIoModuleNamespace {
  _NodeK8sIoModuleNamespace();
  final Overhead = module_node_k8s_io.Overhead.new;
  final OverheadArgs = module_node_k8s_io.Overhead.new;
  final OverheadPatch = module_node_k8s_io.OverheadPatch.new;
  final OverheadPatchArgs = module_node_k8s_io.OverheadPatch.new;
  final RuntimeClass = module_node_k8s_io.RuntimeClass.new;
  final RuntimeClassArgs = module_node_k8s_io.RuntimeClass.new;
  final RuntimeClassList = module_node_k8s_io.RuntimeClassList.new;
  final RuntimeClassListArgs = module_node_k8s_io.RuntimeClassList.new;
  final RuntimeClassPatch = module_node_k8s_io.RuntimeClassPatch.new;
  final RuntimeClassPatchArgs = module_node_k8s_io.RuntimeClassPatch.new;
  final RuntimeClassSpec = module_node_k8s_io.RuntimeClassSpec.new;
  final RuntimeClassSpecArgs = module_node_k8s_io.RuntimeClassSpec.new;
  final RuntimeClassSpecPatch = module_node_k8s_io.RuntimeClassSpecPatch.new;
  final RuntimeClassSpecPatchArgs =
      module_node_k8s_io.RuntimeClassSpecPatch.new;
  final Scheduling = module_node_k8s_io.Scheduling.new;
  final SchedulingArgs = module_node_k8s_io.Scheduling.new;
  final SchedulingPatch = module_node_k8s_io.SchedulingPatch.new;
  final SchedulingPatchArgs = module_node_k8s_io.SchedulingPatch.new;
}

class _PkgModuleNamespace {
  _PkgModuleNamespace();
  final Info = module_pkg.Info.new;
  final InfoArgs = module_pkg.Info.new;
  final InfoPatch = module_pkg.InfoPatch.new;
  final InfoPatchArgs = module_pkg.InfoPatch.new;
}

class _PolicyModuleNamespace {
  _PolicyModuleNamespace();
  final AllowedCSIDriver = module_policy.AllowedCSIDriver.new;
  final AllowedCSIDriverArgs = module_policy.AllowedCSIDriver.new;
  final AllowedCSIDriverPatch = module_policy.AllowedCSIDriverPatch.new;
  final AllowedCSIDriverPatchArgs = module_policy.AllowedCSIDriverPatch.new;
  final AllowedFlexVolume = module_policy.AllowedFlexVolume.new;
  final AllowedFlexVolumeArgs = module_policy.AllowedFlexVolume.new;
  final AllowedFlexVolumePatch = module_policy.AllowedFlexVolumePatch.new;
  final AllowedFlexVolumePatchArgs = module_policy.AllowedFlexVolumePatch.new;
  final AllowedHostPath = module_policy.AllowedHostPath.new;
  final AllowedHostPathArgs = module_policy.AllowedHostPath.new;
  final AllowedHostPathPatch = module_policy.AllowedHostPathPatch.new;
  final AllowedHostPathPatchArgs = module_policy.AllowedHostPathPatch.new;
  final Eviction = module_policy.Eviction.new;
  final EvictionArgs = module_policy.Eviction.new;
  final EvictionPatch = module_policy.EvictionPatch.new;
  final EvictionPatchArgs = module_policy.EvictionPatch.new;
  final FSGroupStrategyOptions = module_policy.FSGroupStrategyOptions.new;
  final FSGroupStrategyOptionsArgs = module_policy.FSGroupStrategyOptions.new;
  final FSGroupStrategyOptionsPatch =
      module_policy.FSGroupStrategyOptionsPatch.new;
  final FSGroupStrategyOptionsPatchArgs =
      module_policy.FSGroupStrategyOptionsPatch.new;
  final HostPortRange = module_policy.HostPortRange.new;
  final HostPortRangeArgs = module_policy.HostPortRange.new;
  final HostPortRangePatch = module_policy.HostPortRangePatch.new;
  final HostPortRangePatchArgs = module_policy.HostPortRangePatch.new;
  final IDRange = module_policy.IDRange.new;
  final IDRangeArgs = module_policy.IDRange.new;
  final IDRangePatch = module_policy.IDRangePatch.new;
  final IDRangePatchArgs = module_policy.IDRangePatch.new;
  final PodDisruptionBudget = module_policy.PodDisruptionBudget.new;
  final PodDisruptionBudgetArgs = module_policy.PodDisruptionBudget.new;
  final PodDisruptionBudgetList = module_policy.PodDisruptionBudgetList.new;
  final PodDisruptionBudgetListArgs = module_policy.PodDisruptionBudgetList.new;
  final PodDisruptionBudgetPatch = module_policy.PodDisruptionBudgetPatch.new;
  final PodDisruptionBudgetPatchArgs =
      module_policy.PodDisruptionBudgetPatch.new;
  final PodDisruptionBudgetSpec = module_policy.PodDisruptionBudgetSpec.new;
  final PodDisruptionBudgetSpecArgs = module_policy.PodDisruptionBudgetSpec.new;
  final PodDisruptionBudgetSpecPatch =
      module_policy.PodDisruptionBudgetSpecPatch.new;
  final PodDisruptionBudgetSpecPatchArgs =
      module_policy.PodDisruptionBudgetSpecPatch.new;
  final PodDisruptionBudgetStatus = module_policy.PodDisruptionBudgetStatus.new;
  final PodDisruptionBudgetStatusArgs =
      module_policy.PodDisruptionBudgetStatus.new;
  final PodDisruptionBudgetStatusPatch =
      module_policy.PodDisruptionBudgetStatusPatch.new;
  final PodDisruptionBudgetStatusPatchArgs =
      module_policy.PodDisruptionBudgetStatusPatch.new;
  final PodSecurityPolicy = module_policy.PodSecurityPolicy.new;
  final PodSecurityPolicyArgs = module_policy.PodSecurityPolicy.new;
  final PodSecurityPolicyList = module_policy.PodSecurityPolicyList.new;
  final PodSecurityPolicyListArgs = module_policy.PodSecurityPolicyList.new;
  final PodSecurityPolicyPatch = module_policy.PodSecurityPolicyPatch.new;
  final PodSecurityPolicyPatchArgs = module_policy.PodSecurityPolicyPatch.new;
  final PodSecurityPolicySpec = module_policy.PodSecurityPolicySpec.new;
  final PodSecurityPolicySpecArgs = module_policy.PodSecurityPolicySpec.new;
  final PodSecurityPolicySpecPatch =
      module_policy.PodSecurityPolicySpecPatch.new;
  final PodSecurityPolicySpecPatchArgs =
      module_policy.PodSecurityPolicySpecPatch.new;
  final RunAsGroupStrategyOptions = module_policy.RunAsGroupStrategyOptions.new;
  final RunAsGroupStrategyOptionsArgs =
      module_policy.RunAsGroupStrategyOptions.new;
  final RunAsGroupStrategyOptionsPatch =
      module_policy.RunAsGroupStrategyOptionsPatch.new;
  final RunAsGroupStrategyOptionsPatchArgs =
      module_policy.RunAsGroupStrategyOptionsPatch.new;
  final RunAsUserStrategyOptions = module_policy.RunAsUserStrategyOptions.new;
  final RunAsUserStrategyOptionsArgs =
      module_policy.RunAsUserStrategyOptions.new;
  final RunAsUserStrategyOptionsPatch =
      module_policy.RunAsUserStrategyOptionsPatch.new;
  final RunAsUserStrategyOptionsPatchArgs =
      module_policy.RunAsUserStrategyOptionsPatch.new;
  final RuntimeClassStrategyOptions =
      module_policy.RuntimeClassStrategyOptions.new;
  final RuntimeClassStrategyOptionsArgs =
      module_policy.RuntimeClassStrategyOptions.new;
  final RuntimeClassStrategyOptionsPatch =
      module_policy.RuntimeClassStrategyOptionsPatch.new;
  final RuntimeClassStrategyOptionsPatchArgs =
      module_policy.RuntimeClassStrategyOptionsPatch.new;
  final SELinuxStrategyOptions = module_policy.SELinuxStrategyOptions.new;
  final SELinuxStrategyOptionsArgs = module_policy.SELinuxStrategyOptions.new;
  final SELinuxStrategyOptionsPatch =
      module_policy.SELinuxStrategyOptionsPatch.new;
  final SELinuxStrategyOptionsPatchArgs =
      module_policy.SELinuxStrategyOptionsPatch.new;
  final SupplementalGroupsStrategyOptions =
      module_policy.SupplementalGroupsStrategyOptions.new;
  final SupplementalGroupsStrategyOptionsArgs =
      module_policy.SupplementalGroupsStrategyOptions.new;
  final SupplementalGroupsStrategyOptionsPatch =
      module_policy.SupplementalGroupsStrategyOptionsPatch.new;
  final SupplementalGroupsStrategyOptionsPatchArgs =
      module_policy.SupplementalGroupsStrategyOptionsPatch.new;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Kubernetes = module_providers.ProviderProvider.new;
  final KubernetesArgs = module_providers.ProviderArgs.new;
  final ProviderArgs = module_providers.ProviderArgs.new;
}

class _RbacAuthorizationK8sIoModuleNamespace {
  _RbacAuthorizationK8sIoModuleNamespace();
  final AggregationRule = module_rbac_authorization_k8s_io.AggregationRule.new;
  final AggregationRuleArgs =
      module_rbac_authorization_k8s_io.AggregationRule.new;
  final AggregationRulePatch =
      module_rbac_authorization_k8s_io.AggregationRulePatch.new;
  final AggregationRulePatchArgs =
      module_rbac_authorization_k8s_io.AggregationRulePatch.new;
  final ClusterRole = module_rbac_authorization_k8s_io.ClusterRole.new;
  final ClusterRoleArgs = module_rbac_authorization_k8s_io.ClusterRole.new;
  final ClusterRoleBinding =
      module_rbac_authorization_k8s_io.ClusterRoleBinding.new;
  final ClusterRoleBindingArgs =
      module_rbac_authorization_k8s_io.ClusterRoleBinding.new;
  final ClusterRoleBindingList =
      module_rbac_authorization_k8s_io.ClusterRoleBindingList.new;
  final ClusterRoleBindingListArgs =
      module_rbac_authorization_k8s_io.ClusterRoleBindingList.new;
  final ClusterRoleBindingPatch =
      module_rbac_authorization_k8s_io.ClusterRoleBindingPatch.new;
  final ClusterRoleBindingPatchArgs =
      module_rbac_authorization_k8s_io.ClusterRoleBindingPatch.new;
  final ClusterRoleList = module_rbac_authorization_k8s_io.ClusterRoleList.new;
  final ClusterRoleListArgs =
      module_rbac_authorization_k8s_io.ClusterRoleList.new;
  final ClusterRolePatch =
      module_rbac_authorization_k8s_io.ClusterRolePatch.new;
  final ClusterRolePatchArgs =
      module_rbac_authorization_k8s_io.ClusterRolePatch.new;
  final PolicyRule = module_rbac_authorization_k8s_io.PolicyRule.new;
  final PolicyRuleArgs = module_rbac_authorization_k8s_io.PolicyRule.new;
  final PolicyRulePatch = module_rbac_authorization_k8s_io.PolicyRulePatch.new;
  final PolicyRulePatchArgs =
      module_rbac_authorization_k8s_io.PolicyRulePatch.new;
  final Role = module_rbac_authorization_k8s_io.Role.new;
  final RoleArgs = module_rbac_authorization_k8s_io.Role.new;
  final RoleBinding = module_rbac_authorization_k8s_io.RoleBinding.new;
  final RoleBindingArgs = module_rbac_authorization_k8s_io.RoleBinding.new;
  final RoleBindingList = module_rbac_authorization_k8s_io.RoleBindingList.new;
  final RoleBindingListArgs =
      module_rbac_authorization_k8s_io.RoleBindingList.new;
  final RoleBindingPatch =
      module_rbac_authorization_k8s_io.RoleBindingPatch.new;
  final RoleBindingPatchArgs =
      module_rbac_authorization_k8s_io.RoleBindingPatch.new;
  final RoleList = module_rbac_authorization_k8s_io.RoleList.new;
  final RoleListArgs = module_rbac_authorization_k8s_io.RoleList.new;
  final RolePatch = module_rbac_authorization_k8s_io.RolePatch.new;
  final RolePatchArgs = module_rbac_authorization_k8s_io.RolePatch.new;
  final RoleRef = module_rbac_authorization_k8s_io.RoleRef.new;
  final RoleRefArgs = module_rbac_authorization_k8s_io.RoleRef.new;
  final RoleRefPatch = module_rbac_authorization_k8s_io.RoleRefPatch.new;
  final RoleRefPatchArgs = module_rbac_authorization_k8s_io.RoleRefPatch.new;
  final Subject = module_rbac_authorization_k8s_io.Subject.new;
  final SubjectArgs = module_rbac_authorization_k8s_io.Subject.new;
  final SubjectPatch = module_rbac_authorization_k8s_io.SubjectPatch.new;
  final SubjectPatchArgs = module_rbac_authorization_k8s_io.SubjectPatch.new;
}

class _ResourceK8sIoModuleNamespace {
  _ResourceK8sIoModuleNamespace();
  final AllocatedDeviceStatus =
      module_resource_k8s_io.AllocatedDeviceStatus.new;
  final AllocatedDeviceStatusArgs =
      module_resource_k8s_io.AllocatedDeviceStatus.new;
  final AllocatedDeviceStatusPatch =
      module_resource_k8s_io.AllocatedDeviceStatusPatch.new;
  final AllocatedDeviceStatusPatchArgs =
      module_resource_k8s_io.AllocatedDeviceStatusPatch.new;
  final AllocationResult = module_resource_k8s_io.AllocationResult.new;
  final AllocationResultArgs = module_resource_k8s_io.AllocationResult.new;
  final AllocationResultPatch =
      module_resource_k8s_io.AllocationResultPatch.new;
  final AllocationResultPatchArgs =
      module_resource_k8s_io.AllocationResultPatch.new;
  final BasicDevice = module_resource_k8s_io.BasicDevice.new;
  final BasicDeviceArgs = module_resource_k8s_io.BasicDevice.new;
  final BasicDevicePatch = module_resource_k8s_io.BasicDevicePatch.new;
  final BasicDevicePatchArgs = module_resource_k8s_io.BasicDevicePatch.new;
  final CELDeviceSelector = module_resource_k8s_io.CELDeviceSelector.new;
  final CELDeviceSelectorArgs = module_resource_k8s_io.CELDeviceSelector.new;
  final CELDeviceSelectorPatch =
      module_resource_k8s_io.CELDeviceSelectorPatch.new;
  final CELDeviceSelectorPatchArgs =
      module_resource_k8s_io.CELDeviceSelectorPatch.new;
  final CapacityRequestPolicy =
      module_resource_k8s_io.CapacityRequestPolicy.new;
  final CapacityRequestPolicyArgs =
      module_resource_k8s_io.CapacityRequestPolicy.new;
  final CapacityRequestPolicyPatch =
      module_resource_k8s_io.CapacityRequestPolicyPatch.new;
  final CapacityRequestPolicyPatchArgs =
      module_resource_k8s_io.CapacityRequestPolicyPatch.new;
  final CapacityRequestPolicyRange =
      module_resource_k8s_io.CapacityRequestPolicyRange.new;
  final CapacityRequestPolicyRangeArgs =
      module_resource_k8s_io.CapacityRequestPolicyRange.new;
  final CapacityRequestPolicyRangePatch =
      module_resource_k8s_io.CapacityRequestPolicyRangePatch.new;
  final CapacityRequestPolicyRangePatchArgs =
      module_resource_k8s_io.CapacityRequestPolicyRangePatch.new;
  final CapacityRequirements = module_resource_k8s_io.CapacityRequirements.new;
  final CapacityRequirementsArgs =
      module_resource_k8s_io.CapacityRequirements.new;
  final CapacityRequirementsPatch =
      module_resource_k8s_io.CapacityRequirementsPatch.new;
  final CapacityRequirementsPatchArgs =
      module_resource_k8s_io.CapacityRequirementsPatch.new;
  final Counter = module_resource_k8s_io.Counter.new;
  final CounterArgs = module_resource_k8s_io.Counter.new;
  final CounterPatch = module_resource_k8s_io.CounterPatch.new;
  final CounterPatchArgs = module_resource_k8s_io.CounterPatch.new;
  final CounterSet = module_resource_k8s_io.CounterSet.new;
  final CounterSetArgs = module_resource_k8s_io.CounterSet.new;
  final CounterSetPatch = module_resource_k8s_io.CounterSetPatch.new;
  final CounterSetPatchArgs = module_resource_k8s_io.CounterSetPatch.new;
  final Device = module_resource_k8s_io.Device.new;
  final DeviceAllocationConfiguration =
      module_resource_k8s_io.DeviceAllocationConfiguration.new;
  final DeviceAllocationConfigurationArgs =
      module_resource_k8s_io.DeviceAllocationConfiguration.new;
  final DeviceAllocationConfigurationPatch =
      module_resource_k8s_io.DeviceAllocationConfigurationPatch.new;
  final DeviceAllocationConfigurationPatchArgs =
      module_resource_k8s_io.DeviceAllocationConfigurationPatch.new;
  final DeviceAllocationResult =
      module_resource_k8s_io.DeviceAllocationResult.new;
  final DeviceAllocationResultArgs =
      module_resource_k8s_io.DeviceAllocationResult.new;
  final DeviceAllocationResultPatch =
      module_resource_k8s_io.DeviceAllocationResultPatch.new;
  final DeviceAllocationResultPatchArgs =
      module_resource_k8s_io.DeviceAllocationResultPatch.new;
  final DeviceArgs = module_resource_k8s_io.Device.new;
  final DeviceAttribute = module_resource_k8s_io.DeviceAttribute.new;
  final DeviceAttributeArgs = module_resource_k8s_io.DeviceAttribute.new;
  final DeviceAttributePatch = module_resource_k8s_io.DeviceAttributePatch.new;
  final DeviceAttributePatchArgs =
      module_resource_k8s_io.DeviceAttributePatch.new;
  final DeviceCapacity = module_resource_k8s_io.DeviceCapacity.new;
  final DeviceCapacityArgs = module_resource_k8s_io.DeviceCapacity.new;
  final DeviceCapacityPatch = module_resource_k8s_io.DeviceCapacityPatch.new;
  final DeviceCapacityPatchArgs =
      module_resource_k8s_io.DeviceCapacityPatch.new;
  final DeviceClaim = module_resource_k8s_io.DeviceClaim.new;
  final DeviceClaimArgs = module_resource_k8s_io.DeviceClaim.new;
  final DeviceClaimConfiguration =
      module_resource_k8s_io.DeviceClaimConfiguration.new;
  final DeviceClaimConfigurationArgs =
      module_resource_k8s_io.DeviceClaimConfiguration.new;
  final DeviceClaimConfigurationPatch =
      module_resource_k8s_io.DeviceClaimConfigurationPatch.new;
  final DeviceClaimConfigurationPatchArgs =
      module_resource_k8s_io.DeviceClaimConfigurationPatch.new;
  final DeviceClaimPatch = module_resource_k8s_io.DeviceClaimPatch.new;
  final DeviceClaimPatchArgs = module_resource_k8s_io.DeviceClaimPatch.new;
  final DeviceClass = module_resource_k8s_io.DeviceClass.new;
  final DeviceClassArgs = module_resource_k8s_io.DeviceClass.new;
  final DeviceClassConfiguration =
      module_resource_k8s_io.DeviceClassConfiguration.new;
  final DeviceClassConfigurationArgs =
      module_resource_k8s_io.DeviceClassConfiguration.new;
  final DeviceClassConfigurationPatch =
      module_resource_k8s_io.DeviceClassConfigurationPatch.new;
  final DeviceClassConfigurationPatchArgs =
      module_resource_k8s_io.DeviceClassConfigurationPatch.new;
  final DeviceClassList = module_resource_k8s_io.DeviceClassList.new;
  final DeviceClassListArgs = module_resource_k8s_io.DeviceClassList.new;
  final DeviceClassPatch = module_resource_k8s_io.DeviceClassPatch.new;
  final DeviceClassPatchArgs = module_resource_k8s_io.DeviceClassPatch.new;
  final DeviceClassSpec = module_resource_k8s_io.DeviceClassSpec.new;
  final DeviceClassSpecArgs = module_resource_k8s_io.DeviceClassSpec.new;
  final DeviceClassSpecPatch = module_resource_k8s_io.DeviceClassSpecPatch.new;
  final DeviceClassSpecPatchArgs =
      module_resource_k8s_io.DeviceClassSpecPatch.new;
  final DeviceConstraint = module_resource_k8s_io.DeviceConstraint.new;
  final DeviceConstraintArgs = module_resource_k8s_io.DeviceConstraint.new;
  final DeviceConstraintPatch =
      module_resource_k8s_io.DeviceConstraintPatch.new;
  final DeviceConstraintPatchArgs =
      module_resource_k8s_io.DeviceConstraintPatch.new;
  final DeviceCounterConsumption =
      module_resource_k8s_io.DeviceCounterConsumption.new;
  final DeviceCounterConsumptionArgs =
      module_resource_k8s_io.DeviceCounterConsumption.new;
  final DeviceCounterConsumptionPatch =
      module_resource_k8s_io.DeviceCounterConsumptionPatch.new;
  final DeviceCounterConsumptionPatchArgs =
      module_resource_k8s_io.DeviceCounterConsumptionPatch.new;
  final DeviceDerivedAttribute =
      module_resource_k8s_io.DeviceDerivedAttribute.new;
  final DeviceDerivedAttributeArgs =
      module_resource_k8s_io.DeviceDerivedAttribute.new;
  final DeviceDerivedAttributePatch =
      module_resource_k8s_io.DeviceDerivedAttributePatch.new;
  final DeviceDerivedAttributePatchArgs =
      module_resource_k8s_io.DeviceDerivedAttributePatch.new;
  final DevicePatch = module_resource_k8s_io.DevicePatch.new;
  final DevicePatchArgs = module_resource_k8s_io.DevicePatch.new;
  final DeviceRequest = module_resource_k8s_io.DeviceRequest.new;
  final DeviceRequestAllocationResult =
      module_resource_k8s_io.DeviceRequestAllocationResult.new;
  final DeviceRequestAllocationResultArgs =
      module_resource_k8s_io.DeviceRequestAllocationResult.new;
  final DeviceRequestAllocationResultPatch =
      module_resource_k8s_io.DeviceRequestAllocationResultPatch.new;
  final DeviceRequestAllocationResultPatchArgs =
      module_resource_k8s_io.DeviceRequestAllocationResultPatch.new;
  final DeviceRequestArgs = module_resource_k8s_io.DeviceRequest.new;
  final DeviceRequestPatch = module_resource_k8s_io.DeviceRequestPatch.new;
  final DeviceRequestPatchArgs = module_resource_k8s_io.DeviceRequestPatch.new;
  final DeviceSelector = module_resource_k8s_io.DeviceSelector.new;
  final DeviceSelectorArgs = module_resource_k8s_io.DeviceSelector.new;
  final DeviceSelectorPatch = module_resource_k8s_io.DeviceSelectorPatch.new;
  final DeviceSelectorPatchArgs =
      module_resource_k8s_io.DeviceSelectorPatch.new;
  final DeviceSubRequest = module_resource_k8s_io.DeviceSubRequest.new;
  final DeviceSubRequestArgs = module_resource_k8s_io.DeviceSubRequest.new;
  final DeviceSubRequestPatch =
      module_resource_k8s_io.DeviceSubRequestPatch.new;
  final DeviceSubRequestPatchArgs =
      module_resource_k8s_io.DeviceSubRequestPatch.new;
  final DeviceTaint = module_resource_k8s_io.DeviceTaint.new;
  final DeviceTaintArgs = module_resource_k8s_io.DeviceTaint.new;
  final DeviceTaintPatch = module_resource_k8s_io.DeviceTaintPatch.new;
  final DeviceTaintPatchArgs = module_resource_k8s_io.DeviceTaintPatch.new;
  final DeviceTaintRule = module_resource_k8s_io.DeviceTaintRule.new;
  final DeviceTaintRuleArgs = module_resource_k8s_io.DeviceTaintRule.new;
  final DeviceTaintRuleList = module_resource_k8s_io.DeviceTaintRuleList.new;
  final DeviceTaintRuleListArgs =
      module_resource_k8s_io.DeviceTaintRuleList.new;
  final DeviceTaintRulePatch = module_resource_k8s_io.DeviceTaintRulePatch.new;
  final DeviceTaintRulePatchArgs =
      module_resource_k8s_io.DeviceTaintRulePatch.new;
  final DeviceTaintRuleSpec = module_resource_k8s_io.DeviceTaintRuleSpec.new;
  final DeviceTaintRuleSpecArgs =
      module_resource_k8s_io.DeviceTaintRuleSpec.new;
  final DeviceTaintRuleSpecPatch =
      module_resource_k8s_io.DeviceTaintRuleSpecPatch.new;
  final DeviceTaintRuleSpecPatchArgs =
      module_resource_k8s_io.DeviceTaintRuleSpecPatch.new;
  final DeviceTaintRuleStatus =
      module_resource_k8s_io.DeviceTaintRuleStatus.new;
  final DeviceTaintRuleStatusArgs =
      module_resource_k8s_io.DeviceTaintRuleStatus.new;
  final DeviceTaintRuleStatusPatch =
      module_resource_k8s_io.DeviceTaintRuleStatusPatch.new;
  final DeviceTaintRuleStatusPatchArgs =
      module_resource_k8s_io.DeviceTaintRuleStatusPatch.new;
  final DeviceTaintSelector = module_resource_k8s_io.DeviceTaintSelector.new;
  final DeviceTaintSelectorArgs =
      module_resource_k8s_io.DeviceTaintSelector.new;
  final DeviceTaintSelectorPatch =
      module_resource_k8s_io.DeviceTaintSelectorPatch.new;
  final DeviceTaintSelectorPatchArgs =
      module_resource_k8s_io.DeviceTaintSelectorPatch.new;
  final DeviceToleration = module_resource_k8s_io.DeviceToleration.new;
  final DeviceTolerationArgs = module_resource_k8s_io.DeviceToleration.new;
  final DeviceTolerationPatch =
      module_resource_k8s_io.DeviceTolerationPatch.new;
  final DeviceTolerationPatchArgs =
      module_resource_k8s_io.DeviceTolerationPatch.new;
  final DriverAllocationResult =
      module_resource_k8s_io.DriverAllocationResult.new;
  final DriverAllocationResultArgs =
      module_resource_k8s_io.DriverAllocationResult.new;
  final DriverAllocationResultPatch =
      module_resource_k8s_io.DriverAllocationResultPatch.new;
  final DriverAllocationResultPatchArgs =
      module_resource_k8s_io.DriverAllocationResultPatch.new;
  final DriverRequests = module_resource_k8s_io.DriverRequests.new;
  final DriverRequestsArgs = module_resource_k8s_io.DriverRequests.new;
  final DriverRequestsPatch = module_resource_k8s_io.DriverRequestsPatch.new;
  final DriverRequestsPatchArgs =
      module_resource_k8s_io.DriverRequestsPatch.new;
  final ExactDeviceRequest = module_resource_k8s_io.ExactDeviceRequest.new;
  final ExactDeviceRequestArgs = module_resource_k8s_io.ExactDeviceRequest.new;
  final ExactDeviceRequestPatch =
      module_resource_k8s_io.ExactDeviceRequestPatch.new;
  final ExactDeviceRequestPatchArgs =
      module_resource_k8s_io.ExactDeviceRequestPatch.new;
  final NamedResourcesAllocationResult =
      module_resource_k8s_io.NamedResourcesAllocationResult.new;
  final NamedResourcesAllocationResultArgs =
      module_resource_k8s_io.NamedResourcesAllocationResult.new;
  final NamedResourcesAllocationResultPatch =
      module_resource_k8s_io.NamedResourcesAllocationResultPatch.new;
  final NamedResourcesAllocationResultPatchArgs =
      module_resource_k8s_io.NamedResourcesAllocationResultPatch.new;
  final NamedResourcesAttribute =
      module_resource_k8s_io.NamedResourcesAttribute.new;
  final NamedResourcesAttributeArgs =
      module_resource_k8s_io.NamedResourcesAttribute.new;
  final NamedResourcesAttributePatch =
      module_resource_k8s_io.NamedResourcesAttributePatch.new;
  final NamedResourcesAttributePatchArgs =
      module_resource_k8s_io.NamedResourcesAttributePatch.new;
  final NamedResourcesFilter = module_resource_k8s_io.NamedResourcesFilter.new;
  final NamedResourcesFilterArgs =
      module_resource_k8s_io.NamedResourcesFilter.new;
  final NamedResourcesFilterPatch =
      module_resource_k8s_io.NamedResourcesFilterPatch.new;
  final NamedResourcesFilterPatchArgs =
      module_resource_k8s_io.NamedResourcesFilterPatch.new;
  final NamedResourcesInstance =
      module_resource_k8s_io.NamedResourcesInstance.new;
  final NamedResourcesInstanceArgs =
      module_resource_k8s_io.NamedResourcesInstance.new;
  final NamedResourcesInstancePatch =
      module_resource_k8s_io.NamedResourcesInstancePatch.new;
  final NamedResourcesInstancePatchArgs =
      module_resource_k8s_io.NamedResourcesInstancePatch.new;
  final NamedResourcesIntSlice =
      module_resource_k8s_io.NamedResourcesIntSlice.new;
  final NamedResourcesIntSliceArgs =
      module_resource_k8s_io.NamedResourcesIntSlice.new;
  final NamedResourcesIntSlicePatch =
      module_resource_k8s_io.NamedResourcesIntSlicePatch.new;
  final NamedResourcesIntSlicePatchArgs =
      module_resource_k8s_io.NamedResourcesIntSlicePatch.new;
  final NamedResourcesRequest =
      module_resource_k8s_io.NamedResourcesRequest.new;
  final NamedResourcesRequestArgs =
      module_resource_k8s_io.NamedResourcesRequest.new;
  final NamedResourcesRequestPatch =
      module_resource_k8s_io.NamedResourcesRequestPatch.new;
  final NamedResourcesRequestPatchArgs =
      module_resource_k8s_io.NamedResourcesRequestPatch.new;
  final NamedResourcesResources =
      module_resource_k8s_io.NamedResourcesResources.new;
  final NamedResourcesResourcesArgs =
      module_resource_k8s_io.NamedResourcesResources.new;
  final NamedResourcesResourcesPatch =
      module_resource_k8s_io.NamedResourcesResourcesPatch.new;
  final NamedResourcesResourcesPatchArgs =
      module_resource_k8s_io.NamedResourcesResourcesPatch.new;
  final NamedResourcesStringSlice =
      module_resource_k8s_io.NamedResourcesStringSlice.new;
  final NamedResourcesStringSliceArgs =
      module_resource_k8s_io.NamedResourcesStringSlice.new;
  final NamedResourcesStringSlicePatch =
      module_resource_k8s_io.NamedResourcesStringSlicePatch.new;
  final NamedResourcesStringSlicePatchArgs =
      module_resource_k8s_io.NamedResourcesStringSlicePatch.new;
  final NetworkDeviceData = module_resource_k8s_io.NetworkDeviceData.new;
  final NetworkDeviceDataArgs = module_resource_k8s_io.NetworkDeviceData.new;
  final NetworkDeviceDataPatch =
      module_resource_k8s_io.NetworkDeviceDataPatch.new;
  final NetworkDeviceDataPatchArgs =
      module_resource_k8s_io.NetworkDeviceDataPatch.new;
  final NodeAllocatableMapping =
      module_resource_k8s_io.NodeAllocatableMapping.new;
  final NodeAllocatableMappingArgs =
      module_resource_k8s_io.NodeAllocatableMapping.new;
  final NodeAllocatableMappingPatch =
      module_resource_k8s_io.NodeAllocatableMappingPatch.new;
  final NodeAllocatableMappingPatchArgs =
      module_resource_k8s_io.NodeAllocatableMappingPatch.new;
  final NodeAllocatableOverhead =
      module_resource_k8s_io.NodeAllocatableOverhead.new;
  final NodeAllocatableOverheadArgs =
      module_resource_k8s_io.NodeAllocatableOverhead.new;
  final NodeAllocatableOverheadPatch =
      module_resource_k8s_io.NodeAllocatableOverheadPatch.new;
  final NodeAllocatableOverheadPatchArgs =
      module_resource_k8s_io.NodeAllocatableOverheadPatch.new;
  final NodeAllocatableResource =
      module_resource_k8s_io.NodeAllocatableResource.new;
  final NodeAllocatableResourceArgs =
      module_resource_k8s_io.NodeAllocatableResource.new;
  final NodeAllocatableResourceMapping =
      module_resource_k8s_io.NodeAllocatableResourceMapping.new;
  final NodeAllocatableResourceMappingArgs =
      module_resource_k8s_io.NodeAllocatableResourceMapping.new;
  final NodeAllocatableResourceMappingPatch =
      module_resource_k8s_io.NodeAllocatableResourceMappingPatch.new;
  final NodeAllocatableResourceMappingPatchArgs =
      module_resource_k8s_io.NodeAllocatableResourceMappingPatch.new;
  final NodeAllocatableResourcePatch =
      module_resource_k8s_io.NodeAllocatableResourcePatch.new;
  final NodeAllocatableResourcePatchArgs =
      module_resource_k8s_io.NodeAllocatableResourcePatch.new;
  final OpaqueDeviceConfiguration =
      module_resource_k8s_io.OpaqueDeviceConfiguration.new;
  final OpaqueDeviceConfigurationArgs =
      module_resource_k8s_io.OpaqueDeviceConfiguration.new;
  final OpaqueDeviceConfigurationPatch =
      module_resource_k8s_io.OpaqueDeviceConfigurationPatch.new;
  final OpaqueDeviceConfigurationPatchArgs =
      module_resource_k8s_io.OpaqueDeviceConfigurationPatch.new;
  final PartitionTypeStatus = module_resource_k8s_io.PartitionTypeStatus.new;
  final PartitionTypeStatusArgs =
      module_resource_k8s_io.PartitionTypeStatus.new;
  final PartitionTypeStatusPatch =
      module_resource_k8s_io.PartitionTypeStatusPatch.new;
  final PartitionTypeStatusPatchArgs =
      module_resource_k8s_io.PartitionTypeStatusPatch.new;
  final PodScheduling = module_resource_k8s_io.PodScheduling.new;
  final PodSchedulingArgs = module_resource_k8s_io.PodScheduling.new;
  final PodSchedulingContext = module_resource_k8s_io.PodSchedulingContext.new;
  final PodSchedulingContextArgs =
      module_resource_k8s_io.PodSchedulingContext.new;
  final PodSchedulingContextList =
      module_resource_k8s_io.PodSchedulingContextList.new;
  final PodSchedulingContextListArgs =
      module_resource_k8s_io.PodSchedulingContextList.new;
  final PodSchedulingContextPatch =
      module_resource_k8s_io.PodSchedulingContextPatch.new;
  final PodSchedulingContextPatchArgs =
      module_resource_k8s_io.PodSchedulingContextPatch.new;
  final PodSchedulingContextSpec =
      module_resource_k8s_io.PodSchedulingContextSpec.new;
  final PodSchedulingContextSpecArgs =
      module_resource_k8s_io.PodSchedulingContextSpec.new;
  final PodSchedulingContextSpecPatch =
      module_resource_k8s_io.PodSchedulingContextSpecPatch.new;
  final PodSchedulingContextSpecPatchArgs =
      module_resource_k8s_io.PodSchedulingContextSpecPatch.new;
  final PodSchedulingContextStatus =
      module_resource_k8s_io.PodSchedulingContextStatus.new;
  final PodSchedulingContextStatusArgs =
      module_resource_k8s_io.PodSchedulingContextStatus.new;
  final PodSchedulingContextStatusPatch =
      module_resource_k8s_io.PodSchedulingContextStatusPatch.new;
  final PodSchedulingContextStatusPatchArgs =
      module_resource_k8s_io.PodSchedulingContextStatusPatch.new;
  final PodSchedulingList = module_resource_k8s_io.PodSchedulingList.new;
  final PodSchedulingListArgs = module_resource_k8s_io.PodSchedulingList.new;
  final PodSchedulingPatch = module_resource_k8s_io.PodSchedulingPatch.new;
  final PodSchedulingPatchArgs = module_resource_k8s_io.PodSchedulingPatch.new;
  final PodSchedulingSpec = module_resource_k8s_io.PodSchedulingSpec.new;
  final PodSchedulingSpecArgs = module_resource_k8s_io.PodSchedulingSpec.new;
  final PodSchedulingSpecPatch =
      module_resource_k8s_io.PodSchedulingSpecPatch.new;
  final PodSchedulingSpecPatchArgs =
      module_resource_k8s_io.PodSchedulingSpecPatch.new;
  final PodSchedulingStatus = module_resource_k8s_io.PodSchedulingStatus.new;
  final PodSchedulingStatusArgs =
      module_resource_k8s_io.PodSchedulingStatus.new;
  final PodSchedulingStatusPatch =
      module_resource_k8s_io.PodSchedulingStatusPatch.new;
  final PodSchedulingStatusPatchArgs =
      module_resource_k8s_io.PodSchedulingStatusPatch.new;
  final PoolStatus = module_resource_k8s_io.PoolStatus.new;
  final PoolStatusArgs = module_resource_k8s_io.PoolStatus.new;
  final PoolStatusPatch = module_resource_k8s_io.PoolStatusPatch.new;
  final PoolStatusPatchArgs = module_resource_k8s_io.PoolStatusPatch.new;
  final ResourceClaim = module_resource_k8s_io.ResourceClaim.new;
  final ResourceClaimArgs = module_resource_k8s_io.ResourceClaim.new;
  final ResourceClaimConsumerReference =
      module_resource_k8s_io.ResourceClaimConsumerReference.new;
  final ResourceClaimConsumerReferenceArgs =
      module_resource_k8s_io.ResourceClaimConsumerReference.new;
  final ResourceClaimConsumerReferencePatch =
      module_resource_k8s_io.ResourceClaimConsumerReferencePatch.new;
  final ResourceClaimConsumerReferencePatchArgs =
      module_resource_k8s_io.ResourceClaimConsumerReferencePatch.new;
  final ResourceClaimList = module_resource_k8s_io.ResourceClaimList.new;
  final ResourceClaimListArgs = module_resource_k8s_io.ResourceClaimList.new;
  final ResourceClaimParameters =
      module_resource_k8s_io.ResourceClaimParameters.new;
  final ResourceClaimParametersArgs =
      module_resource_k8s_io.ResourceClaimParameters.new;
  final ResourceClaimParametersList =
      module_resource_k8s_io.ResourceClaimParametersList.new;
  final ResourceClaimParametersListArgs =
      module_resource_k8s_io.ResourceClaimParametersList.new;
  final ResourceClaimParametersPatch =
      module_resource_k8s_io.ResourceClaimParametersPatch.new;
  final ResourceClaimParametersPatchArgs =
      module_resource_k8s_io.ResourceClaimParametersPatch.new;
  final ResourceClaimParametersReference =
      module_resource_k8s_io.ResourceClaimParametersReference.new;
  final ResourceClaimParametersReferenceArgs =
      module_resource_k8s_io.ResourceClaimParametersReference.new;
  final ResourceClaimParametersReferencePatch =
      module_resource_k8s_io.ResourceClaimParametersReferencePatch.new;
  final ResourceClaimParametersReferencePatchArgs =
      module_resource_k8s_io.ResourceClaimParametersReferencePatch.new;
  final ResourceClaimPatch = module_resource_k8s_io.ResourceClaimPatch.new;
  final ResourceClaimPatchArgs = module_resource_k8s_io.ResourceClaimPatch.new;
  final ResourceClaimSchedulingStatus =
      module_resource_k8s_io.ResourceClaimSchedulingStatus.new;
  final ResourceClaimSchedulingStatusArgs =
      module_resource_k8s_io.ResourceClaimSchedulingStatus.new;
  final ResourceClaimSchedulingStatusPatch =
      module_resource_k8s_io.ResourceClaimSchedulingStatusPatch.new;
  final ResourceClaimSchedulingStatusPatchArgs =
      module_resource_k8s_io.ResourceClaimSchedulingStatusPatch.new;
  final ResourceClaimSpec = module_resource_k8s_io.ResourceClaimSpec.new;
  final ResourceClaimSpecArgs = module_resource_k8s_io.ResourceClaimSpec.new;
  final ResourceClaimSpecPatch =
      module_resource_k8s_io.ResourceClaimSpecPatch.new;
  final ResourceClaimSpecPatchArgs =
      module_resource_k8s_io.ResourceClaimSpecPatch.new;
  final ResourceClaimStatus = module_resource_k8s_io.ResourceClaimStatus.new;
  final ResourceClaimStatusArgs =
      module_resource_k8s_io.ResourceClaimStatus.new;
  final ResourceClaimStatusPatch =
      module_resource_k8s_io.ResourceClaimStatusPatch.new;
  final ResourceClaimStatusPatchArgs =
      module_resource_k8s_io.ResourceClaimStatusPatch.new;
  final ResourceClaimTemplate =
      module_resource_k8s_io.ResourceClaimTemplate.new;
  final ResourceClaimTemplateArgs =
      module_resource_k8s_io.ResourceClaimTemplate.new;
  final ResourceClaimTemplateList =
      module_resource_k8s_io.ResourceClaimTemplateList.new;
  final ResourceClaimTemplateListArgs =
      module_resource_k8s_io.ResourceClaimTemplateList.new;
  final ResourceClaimTemplatePatch =
      module_resource_k8s_io.ResourceClaimTemplatePatch.new;
  final ResourceClaimTemplatePatchArgs =
      module_resource_k8s_io.ResourceClaimTemplatePatch.new;
  final ResourceClaimTemplateSpec =
      module_resource_k8s_io.ResourceClaimTemplateSpec.new;
  final ResourceClaimTemplateSpecArgs =
      module_resource_k8s_io.ResourceClaimTemplateSpec.new;
  final ResourceClaimTemplateSpecPatch =
      module_resource_k8s_io.ResourceClaimTemplateSpecPatch.new;
  final ResourceClaimTemplateSpecPatchArgs =
      module_resource_k8s_io.ResourceClaimTemplateSpecPatch.new;
  final ResourceClass = module_resource_k8s_io.ResourceClass.new;
  final ResourceClassArgs = module_resource_k8s_io.ResourceClass.new;
  final ResourceClassList = module_resource_k8s_io.ResourceClassList.new;
  final ResourceClassListArgs = module_resource_k8s_io.ResourceClassList.new;
  final ResourceClassParameters =
      module_resource_k8s_io.ResourceClassParameters.new;
  final ResourceClassParametersArgs =
      module_resource_k8s_io.ResourceClassParameters.new;
  final ResourceClassParametersList =
      module_resource_k8s_io.ResourceClassParametersList.new;
  final ResourceClassParametersListArgs =
      module_resource_k8s_io.ResourceClassParametersList.new;
  final ResourceClassParametersPatch =
      module_resource_k8s_io.ResourceClassParametersPatch.new;
  final ResourceClassParametersPatchArgs =
      module_resource_k8s_io.ResourceClassParametersPatch.new;
  final ResourceClassParametersReference =
      module_resource_k8s_io.ResourceClassParametersReference.new;
  final ResourceClassParametersReferenceArgs =
      module_resource_k8s_io.ResourceClassParametersReference.new;
  final ResourceClassParametersReferencePatch =
      module_resource_k8s_io.ResourceClassParametersReferencePatch.new;
  final ResourceClassParametersReferencePatchArgs =
      module_resource_k8s_io.ResourceClassParametersReferencePatch.new;
  final ResourceClassPatch = module_resource_k8s_io.ResourceClassPatch.new;
  final ResourceClassPatchArgs = module_resource_k8s_io.ResourceClassPatch.new;
  final ResourceFilter = module_resource_k8s_io.ResourceFilter.new;
  final ResourceFilterArgs = module_resource_k8s_io.ResourceFilter.new;
  final ResourceFilterPatch = module_resource_k8s_io.ResourceFilterPatch.new;
  final ResourceFilterPatchArgs =
      module_resource_k8s_io.ResourceFilterPatch.new;
  final ResourceHandle = module_resource_k8s_io.ResourceHandle.new;
  final ResourceHandleArgs = module_resource_k8s_io.ResourceHandle.new;
  final ResourceHandlePatch = module_resource_k8s_io.ResourceHandlePatch.new;
  final ResourceHandlePatchArgs =
      module_resource_k8s_io.ResourceHandlePatch.new;
  final ResourcePool = module_resource_k8s_io.ResourcePool.new;
  final ResourcePoolArgs = module_resource_k8s_io.ResourcePool.new;
  final ResourcePoolPatch = module_resource_k8s_io.ResourcePoolPatch.new;
  final ResourcePoolPatchArgs = module_resource_k8s_io.ResourcePoolPatch.new;
  final ResourcePoolStatusRequest =
      module_resource_k8s_io.ResourcePoolStatusRequest.new;
  final ResourcePoolStatusRequestArgs =
      module_resource_k8s_io.ResourcePoolStatusRequest.new;
  final ResourcePoolStatusRequestList =
      module_resource_k8s_io.ResourcePoolStatusRequestList.new;
  final ResourcePoolStatusRequestListArgs =
      module_resource_k8s_io.ResourcePoolStatusRequestList.new;
  final ResourcePoolStatusRequestPatch =
      module_resource_k8s_io.ResourcePoolStatusRequestPatch.new;
  final ResourcePoolStatusRequestPatchArgs =
      module_resource_k8s_io.ResourcePoolStatusRequestPatch.new;
  final ResourcePoolStatusRequestSpec =
      module_resource_k8s_io.ResourcePoolStatusRequestSpec.new;
  final ResourcePoolStatusRequestSpecArgs =
      module_resource_k8s_io.ResourcePoolStatusRequestSpec.new;
  final ResourcePoolStatusRequestSpecPatch =
      module_resource_k8s_io.ResourcePoolStatusRequestSpecPatch.new;
  final ResourcePoolStatusRequestSpecPatchArgs =
      module_resource_k8s_io.ResourcePoolStatusRequestSpecPatch.new;
  final ResourcePoolStatusRequestStatus =
      module_resource_k8s_io.ResourcePoolStatusRequestStatus.new;
  final ResourcePoolStatusRequestStatusArgs =
      module_resource_k8s_io.ResourcePoolStatusRequestStatus.new;
  final ResourcePoolStatusRequestStatusPatch =
      module_resource_k8s_io.ResourcePoolStatusRequestStatusPatch.new;
  final ResourcePoolStatusRequestStatusPatchArgs =
      module_resource_k8s_io.ResourcePoolStatusRequestStatusPatch.new;
  final ResourceRequest = module_resource_k8s_io.ResourceRequest.new;
  final ResourceRequestArgs = module_resource_k8s_io.ResourceRequest.new;
  final ResourceRequestPatch = module_resource_k8s_io.ResourceRequestPatch.new;
  final ResourceRequestPatchArgs =
      module_resource_k8s_io.ResourceRequestPatch.new;
  final ResourceSlice = module_resource_k8s_io.ResourceSlice.new;
  final ResourceSliceArgs = module_resource_k8s_io.ResourceSlice.new;
  final ResourceSliceList = module_resource_k8s_io.ResourceSliceList.new;
  final ResourceSliceListArgs = module_resource_k8s_io.ResourceSliceList.new;
  final ResourceSlicePatch = module_resource_k8s_io.ResourceSlicePatch.new;
  final ResourceSlicePatchArgs = module_resource_k8s_io.ResourceSlicePatch.new;
  final ResourceSliceSpec = module_resource_k8s_io.ResourceSliceSpec.new;
  final ResourceSliceSpecArgs = module_resource_k8s_io.ResourceSliceSpec.new;
  final ResourceSliceSpecPatch =
      module_resource_k8s_io.ResourceSliceSpecPatch.new;
  final ResourceSliceSpecPatchArgs =
      module_resource_k8s_io.ResourceSliceSpecPatch.new;
  final ShareableCapacityStatus =
      module_resource_k8s_io.ShareableCapacityStatus.new;
  final ShareableCapacityStatusArgs =
      module_resource_k8s_io.ShareableCapacityStatus.new;
  final ShareableCapacityStatusPatch =
      module_resource_k8s_io.ShareableCapacityStatusPatch.new;
  final ShareableCapacityStatusPatchArgs =
      module_resource_k8s_io.ShareableCapacityStatusPatch.new;
  final ShareableSummaryStatus =
      module_resource_k8s_io.ShareableSummaryStatus.new;
  final ShareableSummaryStatusArgs =
      module_resource_k8s_io.ShareableSummaryStatus.new;
  final ShareableSummaryStatusPatch =
      module_resource_k8s_io.ShareableSummaryStatusPatch.new;
  final ShareableSummaryStatusPatchArgs =
      module_resource_k8s_io.ShareableSummaryStatusPatch.new;
  final StructuredResourceHandle =
      module_resource_k8s_io.StructuredResourceHandle.new;
  final StructuredResourceHandleArgs =
      module_resource_k8s_io.StructuredResourceHandle.new;
  final StructuredResourceHandlePatch =
      module_resource_k8s_io.StructuredResourceHandlePatch.new;
  final StructuredResourceHandlePatchArgs =
      module_resource_k8s_io.StructuredResourceHandlePatch.new;
  final VendorParameters = module_resource_k8s_io.VendorParameters.new;
  final VendorParametersArgs = module_resource_k8s_io.VendorParameters.new;
  final VendorParametersPatch =
      module_resource_k8s_io.VendorParametersPatch.new;
  final VendorParametersPatchArgs =
      module_resource_k8s_io.VendorParametersPatch.new;
}

class _SchedulingK8sIoModuleNamespace {
  _SchedulingK8sIoModuleNamespace();
  final CompositeDisruptionMode =
      module_scheduling_k8s_io.CompositeDisruptionMode.new;
  final CompositeDisruptionModeArgs =
      module_scheduling_k8s_io.CompositeDisruptionMode.new;
  final CompositeDisruptionModePatch =
      module_scheduling_k8s_io.CompositeDisruptionModePatch.new;
  final CompositeDisruptionModePatchArgs =
      module_scheduling_k8s_io.CompositeDisruptionModePatch.new;
  final CompositeGangSchedulingPolicy =
      module_scheduling_k8s_io.CompositeGangSchedulingPolicy.new;
  final CompositeGangSchedulingPolicyArgs =
      module_scheduling_k8s_io.CompositeGangSchedulingPolicy.new;
  final CompositeGangSchedulingPolicyPatch =
      module_scheduling_k8s_io.CompositeGangSchedulingPolicyPatch.new;
  final CompositeGangSchedulingPolicyPatchArgs =
      module_scheduling_k8s_io.CompositeGangSchedulingPolicyPatch.new;
  final CompositePodGroup = module_scheduling_k8s_io.CompositePodGroup.new;
  final CompositePodGroupArgs = module_scheduling_k8s_io.CompositePodGroup.new;
  final CompositePodGroupList =
      module_scheduling_k8s_io.CompositePodGroupList.new;
  final CompositePodGroupListArgs =
      module_scheduling_k8s_io.CompositePodGroupList.new;
  final CompositePodGroupPatch =
      module_scheduling_k8s_io.CompositePodGroupPatch.new;
  final CompositePodGroupPatchArgs =
      module_scheduling_k8s_io.CompositePodGroupPatch.new;
  final CompositePodGroupSchedulingConstraints =
      module_scheduling_k8s_io.CompositePodGroupSchedulingConstraints.new;
  final CompositePodGroupSchedulingConstraintsArgs =
      module_scheduling_k8s_io.CompositePodGroupSchedulingConstraints.new;
  final CompositePodGroupSchedulingConstraintsPatch =
      module_scheduling_k8s_io.CompositePodGroupSchedulingConstraintsPatch.new;
  final CompositePodGroupSchedulingConstraintsPatchArgs =
      module_scheduling_k8s_io.CompositePodGroupSchedulingConstraintsPatch.new;
  final CompositePodGroupSchedulingPolicy =
      module_scheduling_k8s_io.CompositePodGroupSchedulingPolicy.new;
  final CompositePodGroupSchedulingPolicyArgs =
      module_scheduling_k8s_io.CompositePodGroupSchedulingPolicy.new;
  final CompositePodGroupSchedulingPolicyPatch =
      module_scheduling_k8s_io.CompositePodGroupSchedulingPolicyPatch.new;
  final CompositePodGroupSchedulingPolicyPatchArgs =
      module_scheduling_k8s_io.CompositePodGroupSchedulingPolicyPatch.new;
  final CompositePodGroupSpec =
      module_scheduling_k8s_io.CompositePodGroupSpec.new;
  final CompositePodGroupSpecArgs =
      module_scheduling_k8s_io.CompositePodGroupSpec.new;
  final CompositePodGroupSpecPatch =
      module_scheduling_k8s_io.CompositePodGroupSpecPatch.new;
  final CompositePodGroupSpecPatchArgs =
      module_scheduling_k8s_io.CompositePodGroupSpecPatch.new;
  final CompositePodGroupStatus =
      module_scheduling_k8s_io.CompositePodGroupStatus.new;
  final CompositePodGroupStatusArgs =
      module_scheduling_k8s_io.CompositePodGroupStatus.new;
  final CompositePodGroupStatusPatch =
      module_scheduling_k8s_io.CompositePodGroupStatusPatch.new;
  final CompositePodGroupStatusPatchArgs =
      module_scheduling_k8s_io.CompositePodGroupStatusPatch.new;
  final CompositePodGroupTemplate =
      module_scheduling_k8s_io.CompositePodGroupTemplate.new;
  final CompositePodGroupTemplateArgs =
      module_scheduling_k8s_io.CompositePodGroupTemplate.new;
  final CompositePodGroupTemplatePatch =
      module_scheduling_k8s_io.CompositePodGroupTemplatePatch.new;
  final CompositePodGroupTemplatePatchArgs =
      module_scheduling_k8s_io.CompositePodGroupTemplatePatch.new;
  final DisruptionMode = module_scheduling_k8s_io.DisruptionMode.new;
  final DisruptionModeArgs = module_scheduling_k8s_io.DisruptionMode.new;
  final DisruptionModePatch = module_scheduling_k8s_io.DisruptionModePatch.new;
  final DisruptionModePatchArgs =
      module_scheduling_k8s_io.DisruptionModePatch.new;
  final GangSchedulingPolicy =
      module_scheduling_k8s_io.GangSchedulingPolicy.new;
  final GangSchedulingPolicyArgs =
      module_scheduling_k8s_io.GangSchedulingPolicy.new;
  final GangSchedulingPolicyPatch =
      module_scheduling_k8s_io.GangSchedulingPolicyPatch.new;
  final GangSchedulingPolicyPatchArgs =
      module_scheduling_k8s_io.GangSchedulingPolicyPatch.new;
  final PodGroup = module_scheduling_k8s_io.PodGroup.new;
  final PodGroupArgs = module_scheduling_k8s_io.PodGroup.new;
  final PodGroupList = module_scheduling_k8s_io.PodGroupList.new;
  final PodGroupListArgs = module_scheduling_k8s_io.PodGroupList.new;
  final PodGroupPatch = module_scheduling_k8s_io.PodGroupPatch.new;
  final PodGroupPatchArgs = module_scheduling_k8s_io.PodGroupPatch.new;
  final PodGroupPolicy = module_scheduling_k8s_io.PodGroupPolicy.new;
  final PodGroupPolicyArgs = module_scheduling_k8s_io.PodGroupPolicy.new;
  final PodGroupPolicyPatch = module_scheduling_k8s_io.PodGroupPolicyPatch.new;
  final PodGroupPolicyPatchArgs =
      module_scheduling_k8s_io.PodGroupPolicyPatch.new;
  final PodGroupResourceClaim =
      module_scheduling_k8s_io.PodGroupResourceClaim.new;
  final PodGroupResourceClaimArgs =
      module_scheduling_k8s_io.PodGroupResourceClaim.new;
  final PodGroupResourceClaimPatch =
      module_scheduling_k8s_io.PodGroupResourceClaimPatch.new;
  final PodGroupResourceClaimPatchArgs =
      module_scheduling_k8s_io.PodGroupResourceClaimPatch.new;
  final PodGroupResourceClaimStatus =
      module_scheduling_k8s_io.PodGroupResourceClaimStatus.new;
  final PodGroupResourceClaimStatusArgs =
      module_scheduling_k8s_io.PodGroupResourceClaimStatus.new;
  final PodGroupResourceClaimStatusPatch =
      module_scheduling_k8s_io.PodGroupResourceClaimStatusPatch.new;
  final PodGroupResourceClaimStatusPatchArgs =
      module_scheduling_k8s_io.PodGroupResourceClaimStatusPatch.new;
  final PodGroupSchedulingConstraints =
      module_scheduling_k8s_io.PodGroupSchedulingConstraints.new;
  final PodGroupSchedulingConstraintsArgs =
      module_scheduling_k8s_io.PodGroupSchedulingConstraints.new;
  final PodGroupSchedulingConstraintsPatch =
      module_scheduling_k8s_io.PodGroupSchedulingConstraintsPatch.new;
  final PodGroupSchedulingConstraintsPatchArgs =
      module_scheduling_k8s_io.PodGroupSchedulingConstraintsPatch.new;
  final PodGroupSchedulingPolicy =
      module_scheduling_k8s_io.PodGroupSchedulingPolicy.new;
  final PodGroupSchedulingPolicyArgs =
      module_scheduling_k8s_io.PodGroupSchedulingPolicy.new;
  final PodGroupSchedulingPolicyPatch =
      module_scheduling_k8s_io.PodGroupSchedulingPolicyPatch.new;
  final PodGroupSchedulingPolicyPatchArgs =
      module_scheduling_k8s_io.PodGroupSchedulingPolicyPatch.new;
  final PodGroupSpec = module_scheduling_k8s_io.PodGroupSpec.new;
  final PodGroupSpecArgs = module_scheduling_k8s_io.PodGroupSpec.new;
  final PodGroupSpecPatch = module_scheduling_k8s_io.PodGroupSpecPatch.new;
  final PodGroupSpecPatchArgs = module_scheduling_k8s_io.PodGroupSpecPatch.new;
  final PodGroupStatus = module_scheduling_k8s_io.PodGroupStatus.new;
  final PodGroupStatusArgs = module_scheduling_k8s_io.PodGroupStatus.new;
  final PodGroupStatusPatch = module_scheduling_k8s_io.PodGroupStatusPatch.new;
  final PodGroupStatusPatchArgs =
      module_scheduling_k8s_io.PodGroupStatusPatch.new;
  final PodGroupTemplate = module_scheduling_k8s_io.PodGroupTemplate.new;
  final PodGroupTemplateArgs = module_scheduling_k8s_io.PodGroupTemplate.new;
  final PodGroupTemplatePatch =
      module_scheduling_k8s_io.PodGroupTemplatePatch.new;
  final PodGroupTemplatePatchArgs =
      module_scheduling_k8s_io.PodGroupTemplatePatch.new;
  final PodGroupTemplateReference =
      module_scheduling_k8s_io.PodGroupTemplateReference.new;
  final PodGroupTemplateReferenceArgs =
      module_scheduling_k8s_io.PodGroupTemplateReference.new;
  final PodGroupTemplateReferencePatch =
      module_scheduling_k8s_io.PodGroupTemplateReferencePatch.new;
  final PodGroupTemplateReferencePatchArgs =
      module_scheduling_k8s_io.PodGroupTemplateReferencePatch.new;
  final PriorityClass = module_scheduling_k8s_io.PriorityClass.new;
  final PriorityClassArgs = module_scheduling_k8s_io.PriorityClass.new;
  final PriorityClassList = module_scheduling_k8s_io.PriorityClassList.new;
  final PriorityClassListArgs = module_scheduling_k8s_io.PriorityClassList.new;
  final PriorityClassPatch = module_scheduling_k8s_io.PriorityClassPatch.new;
  final PriorityClassPatchArgs =
      module_scheduling_k8s_io.PriorityClassPatch.new;
  final TopologyConstraint = module_scheduling_k8s_io.TopologyConstraint.new;
  final TopologyConstraintArgs =
      module_scheduling_k8s_io.TopologyConstraint.new;
  final TopologyConstraintPatch =
      module_scheduling_k8s_io.TopologyConstraintPatch.new;
  final TopologyConstraintPatchArgs =
      module_scheduling_k8s_io.TopologyConstraintPatch.new;
  final TypedLocalObjectReference =
      module_scheduling_k8s_io.TypedLocalObjectReference.new;
  final TypedLocalObjectReferenceArgs =
      module_scheduling_k8s_io.TypedLocalObjectReference.new;
  final TypedLocalObjectReferencePatch =
      module_scheduling_k8s_io.TypedLocalObjectReferencePatch.new;
  final TypedLocalObjectReferencePatchArgs =
      module_scheduling_k8s_io.TypedLocalObjectReferencePatch.new;
  final Workload = module_scheduling_k8s_io.Workload.new;
  final WorkloadArgs = module_scheduling_k8s_io.Workload.new;
  final WorkloadList = module_scheduling_k8s_io.WorkloadList.new;
  final WorkloadListArgs = module_scheduling_k8s_io.WorkloadList.new;
  final WorkloadPatch = module_scheduling_k8s_io.WorkloadPatch.new;
  final WorkloadPatchArgs = module_scheduling_k8s_io.WorkloadPatch.new;
  final WorkloadPodGroupDisruptionMode =
      module_scheduling_k8s_io.WorkloadPodGroupDisruptionMode.new;
  final WorkloadPodGroupDisruptionModeArgs =
      module_scheduling_k8s_io.WorkloadPodGroupDisruptionMode.new;
  final WorkloadPodGroupDisruptionModePatch =
      module_scheduling_k8s_io.WorkloadPodGroupDisruptionModePatch.new;
  final WorkloadPodGroupDisruptionModePatchArgs =
      module_scheduling_k8s_io.WorkloadPodGroupDisruptionModePatch.new;
  final WorkloadPodGroupGangSchedulingPolicy =
      module_scheduling_k8s_io.WorkloadPodGroupGangSchedulingPolicy.new;
  final WorkloadPodGroupGangSchedulingPolicyArgs =
      module_scheduling_k8s_io.WorkloadPodGroupGangSchedulingPolicy.new;
  final WorkloadPodGroupGangSchedulingPolicyPatch =
      module_scheduling_k8s_io.WorkloadPodGroupGangSchedulingPolicyPatch.new;
  final WorkloadPodGroupGangSchedulingPolicyPatchArgs =
      module_scheduling_k8s_io.WorkloadPodGroupGangSchedulingPolicyPatch.new;
  final WorkloadPodGroupResourceClaim =
      module_scheduling_k8s_io.WorkloadPodGroupResourceClaim.new;
  final WorkloadPodGroupResourceClaimArgs =
      module_scheduling_k8s_io.WorkloadPodGroupResourceClaim.new;
  final WorkloadPodGroupResourceClaimPatch =
      module_scheduling_k8s_io.WorkloadPodGroupResourceClaimPatch.new;
  final WorkloadPodGroupResourceClaimPatchArgs =
      module_scheduling_k8s_io.WorkloadPodGroupResourceClaimPatch.new;
  final WorkloadPodGroupSchedulingConstraints =
      module_scheduling_k8s_io.WorkloadPodGroupSchedulingConstraints.new;
  final WorkloadPodGroupSchedulingConstraintsArgs =
      module_scheduling_k8s_io.WorkloadPodGroupSchedulingConstraints.new;
  final WorkloadPodGroupSchedulingConstraintsPatch =
      module_scheduling_k8s_io.WorkloadPodGroupSchedulingConstraintsPatch.new;
  final WorkloadPodGroupSchedulingConstraintsPatchArgs =
      module_scheduling_k8s_io.WorkloadPodGroupSchedulingConstraintsPatch.new;
  final WorkloadPodGroupSchedulingPolicy =
      module_scheduling_k8s_io.WorkloadPodGroupSchedulingPolicy.new;
  final WorkloadPodGroupSchedulingPolicyArgs =
      module_scheduling_k8s_io.WorkloadPodGroupSchedulingPolicy.new;
  final WorkloadPodGroupSchedulingPolicyPatch =
      module_scheduling_k8s_io.WorkloadPodGroupSchedulingPolicyPatch.new;
  final WorkloadPodGroupSchedulingPolicyPatchArgs =
      module_scheduling_k8s_io.WorkloadPodGroupSchedulingPolicyPatch.new;
  final WorkloadPodGroupTemplateReference =
      module_scheduling_k8s_io.WorkloadPodGroupTemplateReference.new;
  final WorkloadPodGroupTemplateReferenceArgs =
      module_scheduling_k8s_io.WorkloadPodGroupTemplateReference.new;
  final WorkloadPodGroupTemplateReferencePatch =
      module_scheduling_k8s_io.WorkloadPodGroupTemplateReferencePatch.new;
  final WorkloadPodGroupTemplateReferencePatchArgs =
      module_scheduling_k8s_io.WorkloadPodGroupTemplateReferencePatch.new;
  final WorkloadReference = module_scheduling_k8s_io.WorkloadReference.new;
  final WorkloadReferenceArgs = module_scheduling_k8s_io.WorkloadReference.new;
  final WorkloadReferencePatch =
      module_scheduling_k8s_io.WorkloadReferencePatch.new;
  final WorkloadReferencePatchArgs =
      module_scheduling_k8s_io.WorkloadReferencePatch.new;
  final WorkloadSpec = module_scheduling_k8s_io.WorkloadSpec.new;
  final WorkloadSpecArgs = module_scheduling_k8s_io.WorkloadSpec.new;
  final WorkloadSpecPatch = module_scheduling_k8s_io.WorkloadSpecPatch.new;
  final WorkloadSpecPatchArgs = module_scheduling_k8s_io.WorkloadSpecPatch.new;
}

class _SettingsK8sIoModuleNamespace {
  _SettingsK8sIoModuleNamespace();
  final PodPreset = module_settings_k8s_io.PodPreset.new;
  final PodPresetArgs = module_settings_k8s_io.PodPreset.new;
  final PodPresetList = module_settings_k8s_io.PodPresetList.new;
  final PodPresetListArgs = module_settings_k8s_io.PodPresetList.new;
  final PodPresetPatch = module_settings_k8s_io.PodPresetPatch.new;
  final PodPresetPatchArgs = module_settings_k8s_io.PodPresetPatch.new;
  final PodPresetSpec = module_settings_k8s_io.PodPresetSpec.new;
  final PodPresetSpecArgs = module_settings_k8s_io.PodPresetSpec.new;
  final PodPresetSpecPatch = module_settings_k8s_io.PodPresetSpecPatch.new;
  final PodPresetSpecPatchArgs = module_settings_k8s_io.PodPresetSpecPatch.new;
}

class _StorageK8sIoModuleNamespace {
  _StorageK8sIoModuleNamespace();
  final CSIDriver = module_storage_k8s_io.CSIDriver.new;
  final CSIDriverArgs = module_storage_k8s_io.CSIDriver.new;
  final CSIDriverList = module_storage_k8s_io.CSIDriverList.new;
  final CSIDriverListArgs = module_storage_k8s_io.CSIDriverList.new;
  final CSIDriverPatch = module_storage_k8s_io.CSIDriverPatch.new;
  final CSIDriverPatchArgs = module_storage_k8s_io.CSIDriverPatch.new;
  final CSIDriverSpec = module_storage_k8s_io.CSIDriverSpec.new;
  final CSIDriverSpecArgs = module_storage_k8s_io.CSIDriverSpec.new;
  final CSIDriverSpecPatch = module_storage_k8s_io.CSIDriverSpecPatch.new;
  final CSIDriverSpecPatchArgs = module_storage_k8s_io.CSIDriverSpecPatch.new;
  final CSINode = module_storage_k8s_io.CSINode.new;
  final CSINodeArgs = module_storage_k8s_io.CSINode.new;
  final CSINodeDriver = module_storage_k8s_io.CSINodeDriver.new;
  final CSINodeDriverArgs = module_storage_k8s_io.CSINodeDriver.new;
  final CSINodeDriverPatch = module_storage_k8s_io.CSINodeDriverPatch.new;
  final CSINodeDriverPatchArgs = module_storage_k8s_io.CSINodeDriverPatch.new;
  final CSINodeList = module_storage_k8s_io.CSINodeList.new;
  final CSINodeListArgs = module_storage_k8s_io.CSINodeList.new;
  final CSINodePatch = module_storage_k8s_io.CSINodePatch.new;
  final CSINodePatchArgs = module_storage_k8s_io.CSINodePatch.new;
  final CSINodeSpec = module_storage_k8s_io.CSINodeSpec.new;
  final CSINodeSpecArgs = module_storage_k8s_io.CSINodeSpec.new;
  final CSINodeSpecPatch = module_storage_k8s_io.CSINodeSpecPatch.new;
  final CSINodeSpecPatchArgs = module_storage_k8s_io.CSINodeSpecPatch.new;
  final CSINodeStatus = module_storage_k8s_io.CSINodeStatus.new;
  final CSINodeStatusArgs = module_storage_k8s_io.CSINodeStatus.new;
  final CSINodeStatusPatch = module_storage_k8s_io.CSINodeStatusPatch.new;
  final CSINodeStatusPatchArgs = module_storage_k8s_io.CSINodeStatusPatch.new;
  final CSIStorageCapacity = module_storage_k8s_io.CSIStorageCapacity.new;
  final CSIStorageCapacityArgs = module_storage_k8s_io.CSIStorageCapacity.new;
  final CSIStorageCapacityList =
      module_storage_k8s_io.CSIStorageCapacityList.new;
  final CSIStorageCapacityListArgs =
      module_storage_k8s_io.CSIStorageCapacityList.new;
  final CSIStorageCapacityPatch =
      module_storage_k8s_io.CSIStorageCapacityPatch.new;
  final CSIStorageCapacityPatchArgs =
      module_storage_k8s_io.CSIStorageCapacityPatch.new;
  final StorageClass = module_storage_k8s_io.StorageClass.new;
  final StorageClassArgs = module_storage_k8s_io.StorageClass.new;
  final StorageClassList = module_storage_k8s_io.StorageClassList.new;
  final StorageClassListArgs = module_storage_k8s_io.StorageClassList.new;
  final StorageClassPatch = module_storage_k8s_io.StorageClassPatch.new;
  final StorageClassPatchArgs = module_storage_k8s_io.StorageClassPatch.new;
  final StorageHealth = module_storage_k8s_io.StorageHealth.new;
  final StorageHealthArgs = module_storage_k8s_io.StorageHealth.new;
  final StorageHealthCondition =
      module_storage_k8s_io.StorageHealthCondition.new;
  final StorageHealthConditionArgs =
      module_storage_k8s_io.StorageHealthCondition.new;
  final StorageHealthConditionPatch =
      module_storage_k8s_io.StorageHealthConditionPatch.new;
  final StorageHealthConditionPatchArgs =
      module_storage_k8s_io.StorageHealthConditionPatch.new;
  final StorageHealthPatch = module_storage_k8s_io.StorageHealthPatch.new;
  final StorageHealthPatchArgs = module_storage_k8s_io.StorageHealthPatch.new;
  final TokenRequest = module_storage_k8s_io.TokenRequest.new;
  final TokenRequestArgs = module_storage_k8s_io.TokenRequest.new;
  final TokenRequestPatch = module_storage_k8s_io.TokenRequestPatch.new;
  final TokenRequestPatchArgs = module_storage_k8s_io.TokenRequestPatch.new;
  final VolumeAttachment = module_storage_k8s_io.VolumeAttachment.new;
  final VolumeAttachmentArgs = module_storage_k8s_io.VolumeAttachment.new;
  final VolumeAttachmentList = module_storage_k8s_io.VolumeAttachmentList.new;
  final VolumeAttachmentListArgs =
      module_storage_k8s_io.VolumeAttachmentList.new;
  final VolumeAttachmentPatch = module_storage_k8s_io.VolumeAttachmentPatch.new;
  final VolumeAttachmentPatchArgs =
      module_storage_k8s_io.VolumeAttachmentPatch.new;
  final VolumeAttachmentSource =
      module_storage_k8s_io.VolumeAttachmentSource.new;
  final VolumeAttachmentSourceArgs =
      module_storage_k8s_io.VolumeAttachmentSource.new;
  final VolumeAttachmentSourcePatch =
      module_storage_k8s_io.VolumeAttachmentSourcePatch.new;
  final VolumeAttachmentSourcePatchArgs =
      module_storage_k8s_io.VolumeAttachmentSourcePatch.new;
  final VolumeAttachmentSpec = module_storage_k8s_io.VolumeAttachmentSpec.new;
  final VolumeAttachmentSpecArgs =
      module_storage_k8s_io.VolumeAttachmentSpec.new;
  final VolumeAttachmentSpecPatch =
      module_storage_k8s_io.VolumeAttachmentSpecPatch.new;
  final VolumeAttachmentSpecPatchArgs =
      module_storage_k8s_io.VolumeAttachmentSpecPatch.new;
  final VolumeAttachmentStatus =
      module_storage_k8s_io.VolumeAttachmentStatus.new;
  final VolumeAttachmentStatusArgs =
      module_storage_k8s_io.VolumeAttachmentStatus.new;
  final VolumeAttachmentStatusPatch =
      module_storage_k8s_io.VolumeAttachmentStatusPatch.new;
  final VolumeAttachmentStatusPatchArgs =
      module_storage_k8s_io.VolumeAttachmentStatusPatch.new;
  final VolumeAttributesClass = module_storage_k8s_io.VolumeAttributesClass.new;
  final VolumeAttributesClassArgs =
      module_storage_k8s_io.VolumeAttributesClass.new;
  final VolumeAttributesClassList =
      module_storage_k8s_io.VolumeAttributesClassList.new;
  final VolumeAttributesClassListArgs =
      module_storage_k8s_io.VolumeAttributesClassList.new;
  final VolumeAttributesClassPatch =
      module_storage_k8s_io.VolumeAttributesClassPatch.new;
  final VolumeAttributesClassPatchArgs =
      module_storage_k8s_io.VolumeAttributesClassPatch.new;
  final VolumeError = module_storage_k8s_io.VolumeError.new;
  final VolumeErrorArgs = module_storage_k8s_io.VolumeError.new;
  final VolumeErrorPatch = module_storage_k8s_io.VolumeErrorPatch.new;
  final VolumeErrorPatchArgs = module_storage_k8s_io.VolumeErrorPatch.new;
  final VolumeNodeResources = module_storage_k8s_io.VolumeNodeResources.new;
  final VolumeNodeResourcesArgs = module_storage_k8s_io.VolumeNodeResources.new;
  final VolumeNodeResourcesPatch =
      module_storage_k8s_io.VolumeNodeResourcesPatch.new;
  final VolumeNodeResourcesPatchArgs =
      module_storage_k8s_io.VolumeNodeResourcesPatch.new;
}

class _StoragemigrationK8sIoModuleNamespace {
  _StoragemigrationK8sIoModuleNamespace();
  final GroupVersionResource =
      module_storagemigration_k8s_io.GroupVersionResource.new;
  final GroupVersionResourceArgs =
      module_storagemigration_k8s_io.GroupVersionResource.new;
  final GroupVersionResourcePatch =
      module_storagemigration_k8s_io.GroupVersionResourcePatch.new;
  final GroupVersionResourcePatchArgs =
      module_storagemigration_k8s_io.GroupVersionResourcePatch.new;
  final MigrationCondition =
      module_storagemigration_k8s_io.MigrationCondition.new;
  final MigrationConditionArgs =
      module_storagemigration_k8s_io.MigrationCondition.new;
  final MigrationConditionPatch =
      module_storagemigration_k8s_io.MigrationConditionPatch.new;
  final MigrationConditionPatchArgs =
      module_storagemigration_k8s_io.MigrationConditionPatch.new;
  final StorageVersionMigration =
      module_storagemigration_k8s_io.StorageVersionMigration.new;
  final StorageVersionMigrationArgs =
      module_storagemigration_k8s_io.StorageVersionMigration.new;
  final StorageVersionMigrationList =
      module_storagemigration_k8s_io.StorageVersionMigrationList.new;
  final StorageVersionMigrationListArgs =
      module_storagemigration_k8s_io.StorageVersionMigrationList.new;
  final StorageVersionMigrationPatch =
      module_storagemigration_k8s_io.StorageVersionMigrationPatch.new;
  final StorageVersionMigrationPatchArgs =
      module_storagemigration_k8s_io.StorageVersionMigrationPatch.new;
  final StorageVersionMigrationSpec =
      module_storagemigration_k8s_io.StorageVersionMigrationSpec.new;
  final StorageVersionMigrationSpecArgs =
      module_storagemigration_k8s_io.StorageVersionMigrationSpec.new;
  final StorageVersionMigrationSpecPatch =
      module_storagemigration_k8s_io.StorageVersionMigrationSpecPatch.new;
  final StorageVersionMigrationSpecPatchArgs =
      module_storagemigration_k8s_io.StorageVersionMigrationSpecPatch.new;
  final StorageVersionMigrationStatus =
      module_storagemigration_k8s_io.StorageVersionMigrationStatus.new;
  final StorageVersionMigrationStatusArgs =
      module_storagemigration_k8s_io.StorageVersionMigrationStatus.new;
  final StorageVersionMigrationStatusPatch =
      module_storagemigration_k8s_io.StorageVersionMigrationStatusPatch.new;
  final StorageVersionMigrationStatusPatchArgs =
      module_storagemigration_k8s_io.StorageVersionMigrationStatusPatch.new;
}

class _YamlModuleNamespace {
  _YamlModuleNamespace();
  final ConfigFile = module_yaml.ConfigFile.new;
  final ConfigFileArgs = module_yaml.ConfigFileArgs.new;
  final ConfigGroup = module_yaml.ConfigGroup.new;
  final ConfigGroupArgs = module_yaml.ConfigGroupArgs.new;
}
