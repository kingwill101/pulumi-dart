import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_template_auto_run.dart';
import 'image_template_file_customizer.dart';
import 'image_template_identity.dart';
import 'image_template_managed_image_distributor.dart';
import 'image_template_managed_image_source.dart';
import 'image_template_platform_image_source.dart';
import 'image_template_power_shell_customizer.dart';
import 'image_template_properties_error_handling.dart';
import 'image_template_properties_optimize.dart';
import 'image_template_properties_validate.dart';
import 'image_template_restart_customizer.dart';
import 'image_template_shared_image_distributor.dart';
import 'image_template_shared_image_version_source.dart';
import 'image_template_shell_customizer.dart';
import 'image_template_vhd_distributor.dart';
import 'image_template_vm_profile.dart';
import 'image_template_windows_update_customizer.dart';

/// {@template pulumi_virtualmachineimages_virtual_machine_image_template_args_doc}
/// The set of arguments for VirtualMachineImageTemplate.
/// {@endtemplate}
/// {@macro pulumi_virtualmachineimages_virtual_machine_image_template_args_doc}
class VirtualMachineImageTemplateArgs {
  /// Indicates whether or not to automatically run the image template build on template creation or update.
  final pulumi.Input<ImageTemplateAutoRun?>? autoRun;

  /// Maximum duration to wait while building the image template (includes all customizations, optimization, validations, and distributions). Omit or specify 0 to use the default (4 hours).
  final pulumi.Input<int?>? buildTimeoutInMinutes;

  /// Specifies the properties used to describe the customization steps of the image, like Image source etc
  final pulumi.Input<List<dynamic>?>? customize;

  /// The distribution targets where the image output needs to go to.
  final pulumi.Input<List<dynamic>> distribute;

  /// Error handling options upon a build failure
  final pulumi.Input<ImageTemplatePropertiesErrorHandling?>? errorHandling;

  /// The identity of the image template, if configured.
  final pulumi.Input<ImageTemplateIdentity> identity;

  /// The name of the image Template
  final pulumi.Input<String?>? imageTemplateName;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Tags that will be applied to the resource group and/or resources created by the service.
  final pulumi.Input<Map<String, String>?>? managedResourceTags;

  /// Specifies optimization to be performed on image.
  final pulumi.Input<ImageTemplatePropertiesOptimize?>? optimize;

  /// The name of the resource group.
  final pulumi.Input<String> resourceGroupName;

  /// Specifies the properties used to describe the source image.
  final pulumi.Input<dynamic> source;

  /// The staging resource group id in the same subscription as the image template that will be used to build the image. If this field is empty, a resource group with a random name will be created. If the resource group specified in this field doesn't exist, it will be created with the same name. If the resource group specified exists, it must be empty and in the same region as the image template. The resource group created will be deleted during template deletion if this field is empty or the resource group specified doesn't exist, but if the resource group specified exists the resources created in the resource group will be deleted during template deletion and the resource group itself will remain.
  final pulumi.Input<String?>? stagingResourceGroup;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Configuration options and list of validations to be performed on the resulting image.
  final pulumi.Input<ImageTemplatePropertiesValidate?>? validate;

  /// Describes how virtual machine is set up to build images
  final pulumi.Input<ImageTemplateVmProfile?>? vmProfile;

  /// Creates a new [VirtualMachineImageTemplateArgs].
  /// [autoRun] Indicates whether or not to automatically run the image template build on template creation or update.
  /// [buildTimeoutInMinutes] Maximum duration to wait while building the image template (includes all customizations, optimization, validations, and distributions). Omit or specify 0 to use the default (4 hours).
  /// [customize] Specifies the properties used to describe the customization steps of the image, like Image source etc
  /// [distribute] The distribution targets where the image output needs to go to.
  /// [errorHandling] Error handling options upon a build failure
  /// [identity] The identity of the image template, if configured.
  /// [imageTemplateName] The name of the image Template
  /// [location] The geo-location where the resource lives
  /// [managedResourceTags] Tags that will be applied to the resource group and/or resources created by the service.
  /// [optimize] Specifies optimization to be performed on image.
  /// [resourceGroupName] The name of the resource group.
  /// [source] Specifies the properties used to describe the source image.
  /// [stagingResourceGroup] The staging resource group id in the same subscription as the image template that will be used to build the image. If this field is empty, a resource group with a random name will be created. If the resource group specified in this field doesn't exist, it will be created with the same name. If the resource group specified exists, it must be empty and in the same region as the image template. The resource group created will be deleted during template deletion if this field is empty or the resource group specified doesn't exist, but if the resource group specified exists the resources created in the resource group will be deleted during template deletion and the resource group itself will remain.
  /// [tags] Resource tags.
  /// [validate] Configuration options and list of validations to be performed on the resulting image.
  /// [vmProfile] Describes how virtual machine is set up to build images
  new({
    this.autoRun,
    pulumi.Input<int?>? buildTimeoutInMinutes,
    this.customize,
    required this.distribute,
    this.errorHandling,
    required this.identity,
    this.imageTemplateName,
    this.location,
    this.managedResourceTags,
    this.optimize,
    required this.resourceGroupName,
    required this.source,
    this.stagingResourceGroup,
    this.tags,
    this.validate,
    this.vmProfile,
  }) : buildTimeoutInMinutes =
           buildTimeoutInMinutes ?? pulumi.Input.fromValue(0);

  /// Typed view of [customize].
  pulumi.Output<List<VirtualMachineImageTemplateArgsCustomizeUnion>?>?
  get customizeValue => customize
      ?.toOutput()
      .apply<List<VirtualMachineImageTemplateArgsCustomizeUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<VirtualMachineImageTemplateArgsCustomizeUnion>
            >(
              value,
              (items) => pulumi
                  .decodeList<VirtualMachineImageTemplateArgsCustomizeUnion>(
                    items,
                    VirtualMachineImageTemplateArgsCustomizeUnion.fromValue,
                  ),
            ),
      );

  /// Typed view of [distribute].
  pulumi.Output<List<VirtualMachineImageTemplateArgsDistributeUnion>>
  get distributeValue => distribute
      .toOutput()
      .apply<List<VirtualMachineImageTemplateArgsDistributeUnion>>(
        (items) =>
            pulumi.decodeList<VirtualMachineImageTemplateArgsDistributeUnion>(
              items,
              VirtualMachineImageTemplateArgsDistributeUnion.fromValue,
            ),
      );

  /// Typed view of [source].
  pulumi.Output<VirtualMachineImageTemplateArgsSourceUnion> get sourceValue =>
      pulumi.decodeUnionInput<VirtualMachineImageTemplateArgsSourceUnion>(
        source,
        VirtualMachineImageTemplateArgsSourceUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRun':
          ?pulumi.Input.mapOptionalInputValue<
            ImageTemplateAutoRun,
            Map<String, dynamic>
          >(autoRun, (value) => value.toMap()),
      'buildTimeoutInMinutes': ?buildTimeoutInMinutes,
      'customize': ?customize,
      'distribute': distribute,
      'errorHandling':
          ?pulumi.Input.mapOptionalInputValue<
            ImageTemplatePropertiesErrorHandling,
            Map<String, dynamic>
          >(errorHandling, (value) => value.toMap()),
      'identity':
          pulumi.Input.mapInputValue<
            ImageTemplateIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'imageTemplateName': ?imageTemplateName,
      'location': ?location,
      'managedResourceTags': ?managedResourceTags,
      'optimize':
          ?pulumi.Input.mapOptionalInputValue<
            ImageTemplatePropertiesOptimize,
            Map<String, dynamic>
          >(optimize, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'source': source,
      'stagingResourceGroup': ?stagingResourceGroup,
      'tags': ?tags,
      'validate':
          ?pulumi.Input.mapOptionalInputValue<
            ImageTemplatePropertiesValidate,
            Map<String, dynamic>
          >(validate, (value) => value.toMap()),
      'vmProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ImageTemplateVmProfile,
            Map<String, dynamic>
          >(vmProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRun: pulumi.decodeOptionalObjectInput(
        map['autoRun'],
        ImageTemplateAutoRun.fromMap,
      ),
      buildTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['buildTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      customize: pulumi.decodeOptionalInput(
        map['customize'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      distribute: pulumi.decodeInput(
        map['distribute'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      errorHandling: pulumi.decodeOptionalObjectInput(
        map['errorHandling'],
        ImageTemplatePropertiesErrorHandling.fromMap,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        ImageTemplateIdentity.fromMap,
      ),
      imageTemplateName: pulumi.decodeOptionalInput(
        map['imageTemplateName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceTags: pulumi.decodeOptionalInput(
        map['managedResourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      optimize: pulumi.decodeOptionalObjectInput(
        map['optimize'],
        ImageTemplatePropertiesOptimize.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], (value) => value),
      stagingResourceGroup: pulumi.decodeOptionalInput(
        map['stagingResourceGroup'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validate: pulumi.decodeOptionalObjectInput(
        map['validate'],
        ImageTemplatePropertiesValidate.fromMap,
      ),
      vmProfile: pulumi.decodeOptionalObjectInput(
        map['vmProfile'],
        ImageTemplateVmProfile.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class VirtualMachineImageTemplateArgsCustomizeUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VirtualMachineImageTemplateArgsCustomizeUnion item => item,
    ImageTemplateFileCustomizer item =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateFileCustomizer(
        item,
      ),
    ImageTemplatePowerShellCustomizer item =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplatePowerShellCustomizer(
        item,
      ),
    ImageTemplateShellCustomizer item =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateShellCustomizer(
        item,
      ),
    ImageTemplateRestartCustomizer item =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateRestartCustomizer(
        item,
      ),
    ImageTemplateWindowsUpdateCustomizer item =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateWindowsUpdateCustomizer(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VirtualMachineImageTemplateArgsCustomizeUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VirtualMachineImageTemplateArgsCustomizeUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'File' =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateFileCustomizer(
        ImageTemplateFileCustomizer.fromMap(map),
      ),
    'PowerShell' =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplatePowerShellCustomizer(
        ImageTemplatePowerShellCustomizer.fromMap(map),
      ),
    'Shell' =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateShellCustomizer(
        ImageTemplateShellCustomizer.fromMap(map),
      ),
    'WindowsRestart' =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateRestartCustomizer(
        ImageTemplateRestartCustomizer.fromMap(map),
      ),
    'WindowsUpdate' =>
      VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateWindowsUpdateCustomizer(
        ImageTemplateWindowsUpdateCustomizer.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VirtualMachineImageTemplateArgsCustomizeUnion discriminator',
    ),
  };
}

final class const VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateFileCustomizer(
  final ImageTemplateFileCustomizer value,
) extends VirtualMachineImageTemplateArgsCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'File', ...value.toMap()};
}

final class const VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplatePowerShellCustomizer(
  final ImageTemplatePowerShellCustomizer value,
) extends VirtualMachineImageTemplateArgsCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PowerShell', ...value.toMap()};
}

final class const VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateShellCustomizer(
  final ImageTemplateShellCustomizer value,
) extends VirtualMachineImageTemplateArgsCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Shell', ...value.toMap()};
}

final class const VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateRestartCustomizer(
  final ImageTemplateRestartCustomizer value,
) extends VirtualMachineImageTemplateArgsCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WindowsRestart', ...value.toMap()};
}

final class const VirtualMachineImageTemplateArgsCustomizeUnionAsImageTemplateWindowsUpdateCustomizer(
  final ImageTemplateWindowsUpdateCustomizer value,
) extends VirtualMachineImageTemplateArgsCustomizeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WindowsUpdate', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class VirtualMachineImageTemplateArgsDistributeUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VirtualMachineImageTemplateArgsDistributeUnion item => item,
    ImageTemplateManagedImageDistributor item =>
      VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateManagedImageDistributor(
        item,
      ),
    ImageTemplateSharedImageDistributor item =>
      VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateSharedImageDistributor(
        item,
      ),
    ImageTemplateVhdDistributor item =>
      VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateVhdDistributor(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VirtualMachineImageTemplateArgsDistributeUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VirtualMachineImageTemplateArgsDistributeUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ManagedImage' =>
      VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateManagedImageDistributor(
        ImageTemplateManagedImageDistributor.fromMap(map),
      ),
    'SharedImage' =>
      VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateSharedImageDistributor(
        ImageTemplateSharedImageDistributor.fromMap(map),
      ),
    'VHD' =>
      VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateVhdDistributor(
        ImageTemplateVhdDistributor.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VirtualMachineImageTemplateArgsDistributeUnion discriminator',
    ),
  };
}

final class const VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateManagedImageDistributor(
  final ImageTemplateManagedImageDistributor value,
) extends VirtualMachineImageTemplateArgsDistributeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManagedImage', ...value.toMap()};
}

final class const VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateSharedImageDistributor(
  final ImageTemplateSharedImageDistributor value,
) extends VirtualMachineImageTemplateArgsDistributeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SharedImage', ...value.toMap()};
}

final class const VirtualMachineImageTemplateArgsDistributeUnionAsImageTemplateVhdDistributor(
  final ImageTemplateVhdDistributor value,
) extends VirtualMachineImageTemplateArgsDistributeUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VHD', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class VirtualMachineImageTemplateArgsSourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VirtualMachineImageTemplateArgsSourceUnion item => item,
    ImageTemplateManagedImageSource item =>
      VirtualMachineImageTemplateArgsSourceUnionAsImageTemplateManagedImageSource(
        item,
      ),
    ImageTemplatePlatformImageSource item =>
      VirtualMachineImageTemplateArgsSourceUnionAsImageTemplatePlatformImageSource(
        item,
      ),
    ImageTemplateSharedImageVersionSource item =>
      VirtualMachineImageTemplateArgsSourceUnionAsImageTemplateSharedImageVersionSource(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VirtualMachineImageTemplateArgsSourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VirtualMachineImageTemplateArgsSourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ManagedImage' =>
      VirtualMachineImageTemplateArgsSourceUnionAsImageTemplateManagedImageSource(
        ImageTemplateManagedImageSource.fromMap(map),
      ),
    'PlatformImage' =>
      VirtualMachineImageTemplateArgsSourceUnionAsImageTemplatePlatformImageSource(
        ImageTemplatePlatformImageSource.fromMap(map),
      ),
    'SharedImageVersion' =>
      VirtualMachineImageTemplateArgsSourceUnionAsImageTemplateSharedImageVersionSource(
        ImageTemplateSharedImageVersionSource.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VirtualMachineImageTemplateArgsSourceUnion discriminator',
    ),
  };
}

final class const VirtualMachineImageTemplateArgsSourceUnionAsImageTemplateManagedImageSource(
  final ImageTemplateManagedImageSource value,
) extends VirtualMachineImageTemplateArgsSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManagedImage', ...value.toMap()};
}

final class const VirtualMachineImageTemplateArgsSourceUnionAsImageTemplatePlatformImageSource(
  final ImageTemplatePlatformImageSource value,
) extends VirtualMachineImageTemplateArgsSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PlatformImage', ...value.toMap()};
}

final class const VirtualMachineImageTemplateArgsSourceUnionAsImageTemplateSharedImageVersionSource(
  final ImageTemplateSharedImageVersionSource value,
) extends VirtualMachineImageTemplateArgsSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharedImageVersion',
    ...value.toMap(),
  };
}
