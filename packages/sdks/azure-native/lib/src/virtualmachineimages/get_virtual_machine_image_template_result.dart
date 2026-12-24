import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_template_auto_run_response.dart';
import 'image_template_file_customizer_response.dart';
import 'image_template_identity_response.dart';
import 'image_template_last_run_status_response.dart';
import 'image_template_managed_image_distributor_response.dart';
import 'image_template_managed_image_source_response.dart';
import 'image_template_platform_image_source_response.dart';
import 'image_template_power_shell_customizer_response.dart';
import 'image_template_properties_response_error_handling.dart';
import 'image_template_properties_response_optimize.dart';
import 'image_template_properties_response_validate.dart';
import 'image_template_restart_customizer_response.dart';
import 'image_template_shared_image_distributor_response.dart';
import 'image_template_shared_image_version_source_response.dart';
import 'image_template_shell_customizer_response.dart';
import 'image_template_vhd_distributor_response.dart';
import 'image_template_vm_profile_response.dart';
import 'image_template_windows_update_customizer_response.dart';
import 'provisioning_error_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVirtualMachineImageTemplate.
class GetVirtualMachineImageTemplateResult {
  /// Indicates whether or not to automatically run the image template build on template creation or update.
  final ImageTemplateAutoRunResponse? autoRun;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Maximum duration to wait while building the image template (includes all customizations, optimization, validations, and distributions). Omit or specify 0 to use the default (4 hours).
  final int? buildTimeoutInMinutes;

  /// Specifies the properties used to describe the customization steps of the image, like Image source etc
  final List<dynamic>? customize;

  /// The distribution targets where the image output needs to go to.
  final List<dynamic>? distribute;

  /// Error handling options upon a build failure
  final ImageTemplatePropertiesResponseErrorHandling? errorHandling;

  /// The staging resource group id in the same subscription as the image template that will be used to build the image. This read-only field differs from 'stagingResourceGroup' only if the value specified in the 'stagingResourceGroup' field is empty.
  final String? exactStagingResourceGroup;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The identity of the image template, if configured.
  final ImageTemplateIdentityResponse? identity;

  /// State of 'run' that is currently executing or was last executed.
  final ImageTemplateLastRunStatusResponse? lastRunStatus;

  /// The geo-location where the resource lives
  final String? location;

  /// Tags that will be applied to the resource group and/or resources created by the service.
  final Map<String, String>? managedResourceTags;

  /// The name of the resource
  final String? name;

  /// Specifies optimization to be performed on image.
  final ImageTemplatePropertiesResponseOptimize? optimize;

  /// Provisioning error, if any
  final ProvisioningErrorResponse? provisioningError;

  /// Provisioning state of the resource
  final String? provisioningState;

  /// Specifies the properties used to describe the source image.
  final dynamic source;

  /// The staging resource group id in the same subscription as the image template that will be used to build the image. If this field is empty, a resource group with a random name will be created. If the resource group specified in this field doesn't exist, it will be created with the same name. If the resource group specified exists, it must be empty and in the same region as the image template. The resource group created will be deleted during template deletion if this field is empty or the resource group specified doesn't exist, but if the resource group specified exists the resources created in the resource group will be deleted during template deletion and the resource group itself will remain.
  final String? stagingResourceGroup;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Configuration options and list of validations to be performed on the resulting image.
  final ImageTemplatePropertiesResponseValidate? validate;

  /// Describes how virtual machine is set up to build images
  final ImageTemplateVmProfileResponse? vmProfile;

  /// Creates a new [GetVirtualMachineImageTemplateResult].
  /// [autoRun] Indicates whether or not to automatically run the image template build on template creation or update.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [buildTimeoutInMinutes] Maximum duration to wait while building the image template (includes all customizations, optimization, validations, and distributions). Omit or specify 0 to use the default (4 hours).
  /// [customize] Specifies the properties used to describe the customization steps of the image, like Image source etc
  /// [distribute] The distribution targets where the image output needs to go to.
  /// [errorHandling] Error handling options upon a build failure
  /// [exactStagingResourceGroup] The staging resource group id in the same subscription as the image template that will be used to build the image. This read-only field differs from 'stagingResourceGroup' only if the value specified in the 'stagingResourceGroup' field is empty.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] The identity of the image template, if configured.
  /// [lastRunStatus] State of 'run' that is currently executing or was last executed.
  /// [location] The geo-location where the resource lives
  /// [managedResourceTags] Tags that will be applied to the resource group and/or resources created by the service.
  /// [name] The name of the resource
  /// [optimize] Specifies optimization to be performed on image.
  /// [provisioningError] Provisioning error, if any
  /// [provisioningState] Provisioning state of the resource
  /// [source] Specifies the properties used to describe the source image.
  /// [stagingResourceGroup] The staging resource group id in the same subscription as the image template that will be used to build the image. If this field is empty, a resource group with a random name will be created. If the resource group specified in this field doesn't exist, it will be created with the same name. If the resource group specified exists, it must be empty and in the same region as the image template. The resource group created will be deleted during template deletion if this field is empty or the resource group specified doesn't exist, but if the resource group specified exists the resources created in the resource group will be deleted during template deletion and the resource group itself will remain.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [validate] Configuration options and list of validations to be performed on the resulting image.
  /// [vmProfile] Describes how virtual machine is set up to build images
  new({
    this.autoRun,
    this.azureApiVersion,
    int? buildTimeoutInMinutes,
    this.customize,
    this.distribute,
    this.errorHandling,
    this.exactStagingResourceGroup,
    this.id,
    this.identity,
    this.lastRunStatus,
    this.location,
    this.managedResourceTags,
    this.name,
    this.optimize,
    this.provisioningError,
    this.provisioningState,
    this.source,
    this.stagingResourceGroup,
    this.systemData,
    this.tags,
    this.type,
    this.validate,
    this.vmProfile,
  }) : buildTimeoutInMinutes = buildTimeoutInMinutes ?? 0;

  /// Typed view of [customize].
  List<GetVirtualMachineImageTemplateResultCustomizeUnion>?
  get customizeValue => pulumi
      .decodeOptional<List<GetVirtualMachineImageTemplateResultCustomizeUnion>>(
        customize,
        (items) => pulumi
            .decodeList<GetVirtualMachineImageTemplateResultCustomizeUnion>(
              items,
              GetVirtualMachineImageTemplateResultCustomizeUnion.fromValue,
            ),
      );

  /// Typed view of [distribute].
  List<GetVirtualMachineImageTemplateResultDistributeUnion>?
  get distributeValue =>
      pulumi.decodeOptional<
        List<GetVirtualMachineImageTemplateResultDistributeUnion>
      >(
        distribute,
        (items) => pulumi
            .decodeList<GetVirtualMachineImageTemplateResultDistributeUnion>(
              items,
              GetVirtualMachineImageTemplateResultDistributeUnion.fromValue,
            ),
      );

  /// Typed view of [source].
  GetVirtualMachineImageTemplateResultSourceUnion? get sourceValue =>
      pulumi.decodeOptional(
        source,
        GetVirtualMachineImageTemplateResultSourceUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRun': ?autoRun?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'buildTimeoutInMinutes': ?buildTimeoutInMinutes,
      'customize': ?customize,
      'distribute': ?distribute,
      'errorHandling': ?errorHandling?.toMap(),
      'exactStagingResourceGroup': ?exactStagingResourceGroup,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'lastRunStatus': ?lastRunStatus?.toMap(),
      'location': ?location,
      'managedResourceTags': ?managedResourceTags,
      'name': ?name,
      'optimize': ?optimize?.toMap(),
      'provisioningError': ?provisioningError?.toMap(),
      'provisioningState': ?provisioningState,
      'source': ?source,
      'stagingResourceGroup': ?stagingResourceGroup,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'validate': ?validate?.toMap(),
      'vmProfile': ?vmProfile?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRun: pulumi.decodeNullableObject(
        map['autoRun'],
        ImageTemplateAutoRunResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      buildTimeoutInMinutes: pulumi.decodeOptional(
        map['buildTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      customize: pulumi.decodeOptional(
        map['customize'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      distribute: pulumi.decodeOptional(
        map['distribute'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      errorHandling: pulumi.decodeNullableObject(
        map['errorHandling'],
        ImageTemplatePropertiesResponseErrorHandling.fromMap,
      ),
      exactStagingResourceGroup: pulumi.decodeOptional(
        map['exactStagingResourceGroup'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ImageTemplateIdentityResponse.fromMap,
      ),
      lastRunStatus: pulumi.decodeNullableObject(
        map['lastRunStatus'],
        ImageTemplateLastRunStatusResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedResourceTags: pulumi.decodeOptional(
        map['managedResourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      optimize: pulumi.decodeNullableObject(
        map['optimize'],
        ImageTemplatePropertiesResponseOptimize.fromMap,
      ),
      provisioningError: pulumi.decodeNullableObject(
        map['provisioningError'],
        ProvisioningErrorResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptional(map['source'], (value) => value),
      stagingResourceGroup: pulumi.decodeOptional(
        map['stagingResourceGroup'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validate: pulumi.decodeNullableObject(
        map['validate'],
        ImageTemplatePropertiesResponseValidate.fromMap,
      ),
      vmProfile: pulumi.decodeNullableObject(
        map['vmProfile'],
        ImageTemplateVmProfileResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetVirtualMachineImageTemplateResultCustomizeUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetVirtualMachineImageTemplateResultCustomizeUnion item => item,
    ImageTemplateFileCustomizerResponse item =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateFileCustomizerResponse(
        item,
      ),
    ImageTemplatePowerShellCustomizerResponse item =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplatePowerShellCustomizerResponse(
        item,
      ),
    ImageTemplateShellCustomizerResponse item =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateShellCustomizerResponse(
        item,
      ),
    ImageTemplateRestartCustomizerResponse item =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateRestartCustomizerResponse(
        item,
      ),
    ImageTemplateWindowsUpdateCustomizerResponse item =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateWindowsUpdateCustomizerResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetVirtualMachineImageTemplateResultCustomizeUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetVirtualMachineImageTemplateResultCustomizeUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'File' =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateFileCustomizerResponse(
        ImageTemplateFileCustomizerResponse.fromMap(map),
      ),
    'PowerShell' =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplatePowerShellCustomizerResponse(
        ImageTemplatePowerShellCustomizerResponse.fromMap(map),
      ),
    'Shell' =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateShellCustomizerResponse(
        ImageTemplateShellCustomizerResponse.fromMap(map),
      ),
    'WindowsRestart' =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateRestartCustomizerResponse(
        ImageTemplateRestartCustomizerResponse.fromMap(map),
      ),
    'WindowsUpdate' =>
      GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateWindowsUpdateCustomizerResponse(
        ImageTemplateWindowsUpdateCustomizerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetVirtualMachineImageTemplateResultCustomizeUnion discriminator',
    ),
  };
}

final class const GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateFileCustomizerResponse(
  final ImageTemplateFileCustomizerResponse value,
) extends GetVirtualMachineImageTemplateResultCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'File', ...value.toMap()};
}

final class const GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplatePowerShellCustomizerResponse(
  final ImageTemplatePowerShellCustomizerResponse value,
) extends GetVirtualMachineImageTemplateResultCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PowerShell', ...value.toMap()};
}

final class const GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateShellCustomizerResponse(
  final ImageTemplateShellCustomizerResponse value,
) extends GetVirtualMachineImageTemplateResultCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Shell', ...value.toMap()};
}

final class const GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateRestartCustomizerResponse(
  final ImageTemplateRestartCustomizerResponse value,
) extends GetVirtualMachineImageTemplateResultCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WindowsRestart', ...value.toMap()};
}

final class const GetVirtualMachineImageTemplateResultCustomizeUnionAsImageTemplateWindowsUpdateCustomizerResponse(
  final ImageTemplateWindowsUpdateCustomizerResponse value,
) extends GetVirtualMachineImageTemplateResultCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WindowsUpdate', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GetVirtualMachineImageTemplateResultDistributeUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetVirtualMachineImageTemplateResultDistributeUnion item => item,
    ImageTemplateManagedImageDistributorResponse item =>
      GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateManagedImageDistributorResponse(
        item,
      ),
    ImageTemplateSharedImageDistributorResponse item =>
      GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateSharedImageDistributorResponse(
        item,
      ),
    ImageTemplateVhdDistributorResponse item =>
      GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateVhdDistributorResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetVirtualMachineImageTemplateResultDistributeUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetVirtualMachineImageTemplateResultDistributeUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ManagedImage' =>
      GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateManagedImageDistributorResponse(
        ImageTemplateManagedImageDistributorResponse.fromMap(map),
      ),
    'SharedImage' =>
      GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateSharedImageDistributorResponse(
        ImageTemplateSharedImageDistributorResponse.fromMap(map),
      ),
    'VHD' =>
      GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateVhdDistributorResponse(
        ImageTemplateVhdDistributorResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetVirtualMachineImageTemplateResultDistributeUnion discriminator',
    ),
  };
}

final class const GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateManagedImageDistributorResponse(
  final ImageTemplateManagedImageDistributorResponse value,
) extends GetVirtualMachineImageTemplateResultDistributeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManagedImage', ...value.toMap()};
}

final class const GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateSharedImageDistributorResponse(
  final ImageTemplateSharedImageDistributorResponse value,
) extends GetVirtualMachineImageTemplateResultDistributeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SharedImage', ...value.toMap()};
}

final class const GetVirtualMachineImageTemplateResultDistributeUnionAsImageTemplateVhdDistributorResponse(
  final ImageTemplateVhdDistributorResponse value,
) extends GetVirtualMachineImageTemplateResultDistributeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VHD', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GetVirtualMachineImageTemplateResultSourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetVirtualMachineImageTemplateResultSourceUnion item => item,
    ImageTemplateManagedImageSourceResponse item =>
      GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplateManagedImageSourceResponse(
        item,
      ),
    ImageTemplatePlatformImageSourceResponse item =>
      GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplatePlatformImageSourceResponse(
        item,
      ),
    ImageTemplateSharedImageVersionSourceResponse item =>
      GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplateSharedImageVersionSourceResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetVirtualMachineImageTemplateResultSourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetVirtualMachineImageTemplateResultSourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ManagedImage' =>
      GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplateManagedImageSourceResponse(
        ImageTemplateManagedImageSourceResponse.fromMap(map),
      ),
    'PlatformImage' =>
      GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplatePlatformImageSourceResponse(
        ImageTemplatePlatformImageSourceResponse.fromMap(map),
      ),
    'SharedImageVersion' =>
      GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplateSharedImageVersionSourceResponse(
        ImageTemplateSharedImageVersionSourceResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetVirtualMachineImageTemplateResultSourceUnion discriminator',
    ),
  };
}

final class const GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplateManagedImageSourceResponse(
  final ImageTemplateManagedImageSourceResponse value,
) extends GetVirtualMachineImageTemplateResultSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManagedImage', ...value.toMap()};
}

final class const GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplatePlatformImageSourceResponse(
  final ImageTemplatePlatformImageSourceResponse value,
) extends GetVirtualMachineImageTemplateResultSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PlatformImage', ...value.toMap()};
}

final class const GetVirtualMachineImageTemplateResultSourceUnionAsImageTemplateSharedImageVersionSourceResponse(
  final ImageTemplateSharedImageVersionSourceResponse value,
) extends GetVirtualMachineImageTemplateResultSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharedImageVersion',
    ...value.toMap(),
  };
}
