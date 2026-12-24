// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_kms_response.dart';
import 'managed_cluster_security_profile_defender_response.dart';
import 'managed_cluster_security_profile_image_cleaner_response.dart';
import 'managed_cluster_security_profile_workload_identity_response.dart';

/// Security profile for the container service cluster.
class const ManagedClusterSecurityProfileResponse({
  /// Azure Key Vault [key management service](https://kubernetes.io/docs/tasks/administer-cluster/kms-provider/) settings for the security profile.
  final pulumi.Input<AzureKeyVaultKmsResponse?>? azureKeyVaultKms,

  /// A list of up to 10 base64 encoded CAs that will be added to the trust store on all nodes in the cluster. For more information see [Custom CA Trust Certificates](https://learn.microsoft.com/en-us/azure/aks/custom-certificate-authority).
  final pulumi.Input<List<String>?>? customCATrustCertificates,

  /// Microsoft Defender settings for the security profile.
  final pulumi.Input<ManagedClusterSecurityProfileDefenderResponse?>? defender,

  /// Image Cleaner settings for the security profile.
  final pulumi.Input<ManagedClusterSecurityProfileImageCleanerResponse?>?
  imageCleaner,

  /// Workload identity settings for the security profile. Workload identity enables Kubernetes applications to access Azure cloud resources securely with Azure AD. See https://aka.ms/aks/wi for more details.
  final pulumi.Input<ManagedClusterSecurityProfileWorkloadIdentityResponse?>?
  workloadIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureKeyVaultKms':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultKmsResponse,
            Map<String, dynamic>
          >(azureKeyVaultKms, (value) => value.toMap()),
      'customCATrustCertificates': ?customCATrustCertificates,
      'defender':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterSecurityProfileDefenderResponse,
            Map<String, dynamic>
          >(defender, (value) => value.toMap()),
      'imageCleaner':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterSecurityProfileImageCleanerResponse,
            Map<String, dynamic>
          >(imageCleaner, (value) => value.toMap()),
      'workloadIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterSecurityProfileWorkloadIdentityResponse,
            Map<String, dynamic>
          >(workloadIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureKeyVaultKms: pulumi.decodeOptionalObjectInput(
        map['azureKeyVaultKms'],
        AzureKeyVaultKmsResponse.fromMap,
      ),
      customCATrustCertificates: pulumi.decodeOptionalInput(
        map['customCATrustCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defender: pulumi.decodeOptionalObjectInput(
        map['defender'],
        ManagedClusterSecurityProfileDefenderResponse.fromMap,
      ),
      imageCleaner: pulumi.decodeOptionalObjectInput(
        map['imageCleaner'],
        ManagedClusterSecurityProfileImageCleanerResponse.fromMap,
      ),
      workloadIdentity: pulumi.decodeOptionalObjectInput(
        map['workloadIdentity'],
        ManagedClusterSecurityProfileWorkloadIdentityResponse.fromMap,
      ),
    );
  }
}
