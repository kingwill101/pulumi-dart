// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'architecture_values_enum_value_response.dart';
import 'block_device_mapping_response.dart';
import 'boot_mode_values_enum_value_response.dart';
import 'device_type_enum_value_response.dart';
import 'hypervisor_type_enum_value_response.dart';
import 'image_state_enum_value_response.dart';
import 'image_type_values_enum_value_response.dart';
import 'imds_support_values_enum_value_response.dart';
import 'platform_values_enum_value_response.dart';
import 'product_code_response.dart';
import 'state_reason_response.dart';
import 'tag_response.dart';
import 'tpm_support_values_enum_value_response.dart';
import 'virtualization_type_enum_value_response.dart';

/// Definition of awsEc2Image
class const AwsEc2ImagePropertiesResponse({
  /// &lt;p&gt;The architecture of the image.&lt;/p&gt;
  final pulumi.Input<ArchitectureValuesEnumValueResponse?>? architecture,

  /// &lt;p&gt;Any block device mapping entries.&lt;/p&gt;
  final pulumi.Input<List<BlockDeviceMappingResponse>?>? blockDeviceMappings,

  /// &lt;p&gt;The boot mode of the image. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-boot.html'&gt;Boot modes&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<BootModeValuesEnumValueResponse?>? bootMode,

  /// &lt;p&gt;The date and time the image was created.&lt;/p&gt;
  final pulumi.Input<String?>? creationDate,

  /// &lt;p&gt;The date and time to deprecate the AMI, in UTC, in the following format: &lt;i&gt;YYYY&lt;/i&gt;-&lt;i&gt;MM&lt;/i&gt;-&lt;i&gt;DD&lt;/i&gt;T&lt;i&gt;HH&lt;/i&gt;:&lt;i&gt;MM&lt;/i&gt;:&lt;i&gt;SS&lt;/i&gt;Z. If you specified a value for seconds, Amazon EC2 rounds the seconds to the nearest minute.&lt;/p&gt;
  final pulumi.Input<String?>? deprecationTime,

  /// &lt;p&gt;Indicates whether deregistration protection is enabled for the AMI.&lt;/p&gt;
  final pulumi.Input<String?>? deregistrationProtection,

  /// &lt;p&gt;The description of the AMI that was provided during image creation.&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;Specifies whether enhanced networking with ENA is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? enaSupport,

  /// &lt;p&gt;The hypervisor type of the image. Only &lt;code&gt;xen&lt;/code&gt; is supported. &lt;code&gt;ovm&lt;/code&gt; is not supported.&lt;/p&gt;
  final pulumi.Input<HypervisorTypeEnumValueResponse?>? hypervisor,

  /// &lt;p&gt;The ID of the AMI.&lt;/p&gt;
  final pulumi.Input<String?>? imageId,

  /// &lt;p&gt;The location of the AMI.&lt;/p&gt;
  final pulumi.Input<String?>? imageLocation,

  /// &lt;p&gt;The owner alias (&lt;code&gt;amazon&lt;/code&gt; | &lt;code&gt;aws-marketplace&lt;/code&gt;).&lt;/p&gt;
  final pulumi.Input<String?>? imageOwnerAlias,

  /// &lt;p&gt;The type of image.&lt;/p&gt;
  final pulumi.Input<ImageTypeValuesEnumValueResponse?>? imageType,

  /// &lt;p&gt;If &lt;code&gt;v2.0&lt;/code&gt;, it indicates that IMDSv2 is specified in the AMI. Instances launched from this AMI will have &lt;code&gt;HttpTokens&lt;/code&gt; automatically set to &lt;code&gt;required&lt;/code&gt; so that, by default, the instance requires that IMDSv2 is used when requesting instance metadata. In addition, &lt;code&gt;HttpPutResponseHopLimit&lt;/code&gt; is set to &lt;code&gt;2&lt;/code&gt;. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-IMDS-new-instances.html#configure-IMDS-new-instances-ami-configuration'&gt;Configure the AMI&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<ImdsSupportValuesEnumValueResponse?>? imdsSupport,

  /// &lt;p&gt;The kernel associated with the image, if any. Only applicable for machine images.&lt;/p&gt;
  final pulumi.Input<String?>? kernelId,

  /// &lt;p&gt;The date and time, in &lt;a href='http://www.iso.org/iso/iso8601'&gt;ISO 8601 date-time format&lt;/a&gt;, when the AMI was last used to launch an EC2 instance. When the AMI is used to launch an instance, there is a 24-hour delay before that usage is reported.&lt;/p&gt; &lt;note&gt; &lt;p&gt; &lt;code&gt;lastLaunchedTime&lt;/code&gt; data is available starting April 2017.&lt;/p&gt; &lt;/note&gt;
  final pulumi.Input<String?>? lastLaunchedTime,

  /// &lt;p&gt;The name of the AMI that was provided during image creation.&lt;/p&gt;
  final pulumi.Input<String?>? name,

  /// &lt;p&gt;The ID of the Amazon Web Services account that owns the image.&lt;/p&gt;
  final pulumi.Input<String?>? ownerId,

  /// &lt;p&gt;This value is set to &lt;code&gt;windows&lt;/code&gt; for Windows AMIs; otherwise, it is blank.&lt;/p&gt;
  final pulumi.Input<PlatformValuesEnumValueResponse?>? platform,

  /// &lt;p&gt;The platform details associated with the billing code of the AMI. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-billing-info.html'&gt;Understand AMI billing information&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? platformDetails,

  /// &lt;p&gt;Any product codes associated with the AMI.&lt;/p&gt;
  final pulumi.Input<List<ProductCodeResponse>?>? productCodes,

  /// &lt;p&gt;Indicates whether the image has public launch permissions. The value is &lt;code&gt;true&lt;/code&gt; if this image has public launch permissions or &lt;code&gt;false&lt;/code&gt; if it has only implicit and explicit launch permissions.&lt;/p&gt;
  final pulumi.Input<bool?>? public,

  /// &lt;p&gt;The RAM disk associated with the image, if any. Only applicable for machine images.&lt;/p&gt;
  final pulumi.Input<String?>? ramdiskId,

  /// &lt;p&gt;The device name of the root device volume (for example, &lt;code&gt;/dev/sda1&lt;/code&gt;).&lt;/p&gt;
  final pulumi.Input<String?>? rootDeviceName,

  /// &lt;p&gt;The type of root device used by the AMI. The AMI can use an Amazon EBS volume or an instance store volume.&lt;/p&gt;
  final pulumi.Input<DeviceTypeEnumValueResponse?>? rootDeviceType,

  /// &lt;p&gt;The ID of the instance that the AMI was created from if the AMI was created using &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateImage.html'&gt;CreateImage&lt;/a&gt;. This field only appears if the AMI was created using CreateImage.&lt;/p&gt;
  final pulumi.Input<String?>? sourceInstanceId,

  /// &lt;p&gt;Specifies whether enhanced networking with the Intel 82599 Virtual Function interface is enabled.&lt;/p&gt;
  final pulumi.Input<String?>? sriovNetSupport,

  /// &lt;p&gt;The current state of the AMI. If the state is &lt;code&gt;available&lt;/code&gt;, the image is successfully registered and can be used to launch an instance.&lt;/p&gt;
  final pulumi.Input<ImageStateEnumValueResponse?>? state,

  /// &lt;p&gt;The reason for the state change.&lt;/p&gt;
  final pulumi.Input<StateReasonResponse?>? stateReason,

  /// &lt;p&gt;Any tags assigned to the image.&lt;/p&gt;
  final pulumi.Input<List<TagResponse>?>? tags,

  /// &lt;p&gt;If the image is configured for NitroTPM support, the value is &lt;code&gt;v2.0&lt;/code&gt;. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitrotpm.html'&gt;NitroTPM&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<TpmSupportValuesEnumValueResponse?>? tpmSupport,

  /// &lt;p&gt;The operation of the Amazon EC2 instance and the billing code that is associated with the AMI. &lt;code&gt;usageOperation&lt;/code&gt; corresponds to the &lt;a href='https://docs.aws.amazon.com/cur/latest/userguide/Lineitem-columns.html#Lineitem-details-O-Operation'&gt;lineitem/Operation&lt;/a&gt; column on your Amazon Web Services Cost and Usage Report and in the &lt;a href='https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/price-changes.html'&gt;Amazon Web Services Price List API&lt;/a&gt;. You can view these fields on the &lt;b&gt;Instances&lt;/b&gt; or &lt;b&gt;AMIs&lt;/b&gt; pages in the Amazon EC2 console, or in the responses that are returned by the &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeImages.html'&gt;DescribeImages&lt;/a&gt; command in the Amazon EC2 API, or the &lt;a href='https://docs.aws.amazon.com/cli/latest/reference/ec2/describe-images.html'&gt;describe-images&lt;/a&gt; command in the CLI.&lt;/p&gt;
  final pulumi.Input<String?>? usageOperation,

  /// &lt;p&gt;The type of virtualization of the AMI.&lt;/p&gt;
  final pulumi.Input<VirtualizationTypeEnumValueResponse?>? virtualizationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<
            ArchitectureValuesEnumValueResponse,
            Map<String, dynamic>
          >(architecture, (value) => value.toMap()),
      'blockDeviceMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BlockDeviceMappingResponse>,
            List<Map<String, dynamic>>
          >(
            blockDeviceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  BlockDeviceMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootMode':
          ?pulumi.Input.mapOptionalInputValue<
            BootModeValuesEnumValueResponse,
            Map<String, dynamic>
          >(bootMode, (value) => value.toMap()),
      'creationDate': ?creationDate,
      'deprecationTime': ?deprecationTime,
      'deregistrationProtection': ?deregistrationProtection,
      'description': ?description,
      'enaSupport': ?enaSupport,
      'hypervisor':
          ?pulumi.Input.mapOptionalInputValue<
            HypervisorTypeEnumValueResponse,
            Map<String, dynamic>
          >(hypervisor, (value) => value.toMap()),
      'imageId': ?imageId,
      'imageLocation': ?imageLocation,
      'imageOwnerAlias': ?imageOwnerAlias,
      'imageType':
          ?pulumi.Input.mapOptionalInputValue<
            ImageTypeValuesEnumValueResponse,
            Map<String, dynamic>
          >(imageType, (value) => value.toMap()),
      'imdsSupport':
          ?pulumi.Input.mapOptionalInputValue<
            ImdsSupportValuesEnumValueResponse,
            Map<String, dynamic>
          >(imdsSupport, (value) => value.toMap()),
      'kernelId': ?kernelId,
      'lastLaunchedTime': ?lastLaunchedTime,
      'name': ?name,
      'ownerId': ?ownerId,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            PlatformValuesEnumValueResponse,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'platformDetails': ?platformDetails,
      'productCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProductCodeResponse>,
            List<Map<String, dynamic>>
          >(
            productCodes,
            (value) =>
                pulumi.Input.encodeList<
                  ProductCodeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'public': ?public,
      'ramdiskId': ?ramdiskId,
      'rootDeviceName': ?rootDeviceName,
      'rootDeviceType':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceTypeEnumValueResponse,
            Map<String, dynamic>
          >(rootDeviceType, (value) => value.toMap()),
      'sourceInstanceId': ?sourceInstanceId,
      'sriovNetSupport': ?sriovNetSupport,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            ImageStateEnumValueResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'stateReason':
          ?pulumi.Input.mapOptionalInputValue<
            StateReasonResponse,
            Map<String, dynamic>
          >(stateReason, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tpmSupport':
          ?pulumi.Input.mapOptionalInputValue<
            TpmSupportValuesEnumValueResponse,
            Map<String, dynamic>
          >(tpmSupport, (value) => value.toMap()),
      'usageOperation': ?usageOperation,
      'virtualizationType':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualizationTypeEnumValueResponse,
            Map<String, dynamic>
          >(virtualizationType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptionalObjectInput(
        map['architecture'],
        ArchitectureValuesEnumValueResponse.fromMap,
      ),
      blockDeviceMappings: pulumi.decodeOptionalInput(
        map['blockDeviceMappings'],
        (value) =>
            pulumi.decodeObjectList(value, BlockDeviceMappingResponse.fromMap),
      ),
      bootMode: pulumi.decodeOptionalObjectInput(
        map['bootMode'],
        BootModeValuesEnumValueResponse.fromMap,
      ),
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      deprecationTime: pulumi.decodeOptionalInput(
        map['deprecationTime'],
        pulumi.decodeString,
      ),
      deregistrationProtection: pulumi.decodeOptionalInput(
        map['deregistrationProtection'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enaSupport: pulumi.decodeOptionalInput(
        map['enaSupport'],
        pulumi.decodeBool,
      ),
      hypervisor: pulumi.decodeOptionalObjectInput(
        map['hypervisor'],
        HypervisorTypeEnumValueResponse.fromMap,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      imageLocation: pulumi.decodeOptionalInput(
        map['imageLocation'],
        pulumi.decodeString,
      ),
      imageOwnerAlias: pulumi.decodeOptionalInput(
        map['imageOwnerAlias'],
        pulumi.decodeString,
      ),
      imageType: pulumi.decodeOptionalObjectInput(
        map['imageType'],
        ImageTypeValuesEnumValueResponse.fromMap,
      ),
      imdsSupport: pulumi.decodeOptionalObjectInput(
        map['imdsSupport'],
        ImdsSupportValuesEnumValueResponse.fromMap,
      ),
      kernelId: pulumi.decodeOptionalInput(
        map['kernelId'],
        pulumi.decodeString,
      ),
      lastLaunchedTime: pulumi.decodeOptionalInput(
        map['lastLaunchedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        PlatformValuesEnumValueResponse.fromMap,
      ),
      platformDetails: pulumi.decodeOptionalInput(
        map['platformDetails'],
        pulumi.decodeString,
      ),
      productCodes: pulumi.decodeOptionalInput(
        map['productCodes'],
        (value) => pulumi.decodeObjectList(value, ProductCodeResponse.fromMap),
      ),
      public: pulumi.decodeOptionalInput(map['public'], pulumi.decodeBool),
      ramdiskId: pulumi.decodeOptionalInput(
        map['ramdiskId'],
        pulumi.decodeString,
      ),
      rootDeviceName: pulumi.decodeOptionalInput(
        map['rootDeviceName'],
        pulumi.decodeString,
      ),
      rootDeviceType: pulumi.decodeOptionalObjectInput(
        map['rootDeviceType'],
        DeviceTypeEnumValueResponse.fromMap,
      ),
      sourceInstanceId: pulumi.decodeOptionalInput(
        map['sourceInstanceId'],
        pulumi.decodeString,
      ),
      sriovNetSupport: pulumi.decodeOptionalInput(
        map['sriovNetSupport'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        ImageStateEnumValueResponse.fromMap,
      ),
      stateReason: pulumi.decodeOptionalObjectInput(
        map['stateReason'],
        StateReasonResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      tpmSupport: pulumi.decodeOptionalObjectInput(
        map['tpmSupport'],
        TpmSupportValuesEnumValueResponse.fromMap,
      ),
      usageOperation: pulumi.decodeOptionalInput(
        map['usageOperation'],
        pulumi.decodeString,
      ),
      virtualizationType: pulumi.decodeOptionalObjectInput(
        map['virtualizationType'],
        VirtualizationTypeEnumValueResponse.fromMap,
      ),
    );
  }
}
