import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_cookbook_components/pulumi_dart_cookbook_components.dart';
import 'package:pulumi_gcp/pulumi_gcp.dart' as gcp;

/// Provisions Firebase and Google Cloud resources for a small backend.
///
/// This is the Pulumi port of the Terradart cookbook recipe. The Firebase
/// resources originated in the Google Beta Terraform provider, but Pulumi
/// exposes them through the generated GCP provider package.
class FirebaseAppBackendStack extends pulumi.Stack {
  FirebaseAppBackendStack() {
    final config = pulumi.Config();
    final provider = cookbookProvider(config);
    if (provider == CookbookProvider.aws) {
      _createAws(config);
      return;
    }

    final gcpConfig = pulumi.Config('gcp');
    final projectId = gcpConfig.require('project');
    final region = gcpConfig.get('region') ?? 'asia-northeast1';

    final apiFirebase = gcp.projects.Service(
      'api-firebase',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'firebase.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );

    final apiFirestore = gcp.projects.Service(
      'api-firestore',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'firestore.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );

    final apiRun = gcp.projects.Service(
      'api-run',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'run.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );

    final apiStorage = gcp.projects.Service(
      'api-storage',
      args: gcp.projects.ServiceArgs(
        project: projectId.output(),
        service: 'storage.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
    );

    final firebaseProject = gcp.firebase.Project(
      'firebase-core',
      args: gcp.firebase.ProjectArgs(project: projectId.output()),
      options: pulumi.CustomResourceOptions(dependsOn: [apiFirebase]),
    );

    final webApp = gcp.firebase.WebApp(
      'web-client',
      args: gcp.firebase.WebAppArgs(
        displayName: 'Frontend Client'.output(),
        project: projectId.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [firebaseProject]),
    );

    final firestoreDatabase = gcp.firestore.Database(
      'default-database',
      args: gcp.firestore.DatabaseArgs(
        locationId: region.output(),
        name: '(default)'.output(),
        project: projectId.output(),
        type: 'FIRESTORE_NATIVE'.output(),
        deleteProtectionState: 'DELETE_PROTECTION_DISABLED'.output(),
        deletionPolicy: 'DELETE'.output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiFirestore, firebaseProject],
      ),
    );

    final uploadsBucket = gcp.storage.Bucket(
      'uploads',
      args: gcp.storage.BucketArgs(
        name: '$projectId-app-uploads'.output(),
        location: 'ASIA-NORTHEAST1'.output(),
        project: projectId.output(),
        storageClass: 'STANDARD'.output(),
        uniformBucketLevelAccess: true.output(),
        forceDestroy: true.output(),
      ),
      options: pulumi.CustomResourceOptions(dependsOn: [apiStorage]),
    );

    final backendApi = gcp.cloudrunv2.Service(
      'backend-api',
      args: gcp.cloudrunv2.ServiceArgs(
        location: region.output(),
        name: 'backend-api'.output(),
        project: projectId.output(),
        deletionProtection: false.output(),
        template: gcp.cloudrunv2
            .ServiceTemplate(
              containers: [
                gcp.cloudrunv2.ServiceTemplateContainer(
                  name: 'server'.output(),
                  image: 'us-docker.pkg.dev/cloudrun/container/hello'.output(),
                  ports: gcp.cloudrunv2
                      .ServiceTemplateContainerPorts(
                        containerPort: 8080.output(),
                      )
                      .output(),
                  envs: [
                    gcp.cloudrunv2.ServiceTemplateContainerEnv(
                      name: 'UPLOAD_BUCKET_NAME'.output(),
                      value: uploadsBucket.name,
                    ),
                  ].output(),
                ),
              ].output(),
            )
            .output(),
      ),
      options: pulumi.CustomResourceOptions(
        dependsOn: [apiRun, firestoreDatabase],
      ),
    );

    registerOutputs({
      'provider': 'gcp'.output(),
      'project_id': projectId.output(),
      'region': region.output(),
      'firebase_app_id': webApp.appId,
      'upload_bucket_name': uploadsBucket.name,
      'firestore_database_name': firestoreDatabase.name,
      'backend_service_uri': backendApi.uri,
    });
  }

  void _createAws(pulumi.Config config) {
    final region = config.get('region') ?? 'us-east-1';
    final bootstrapRepository =
        config.getBoolean('bootstrapRepository') ?? false;
    final repository = AwsContainerRepository(
      'backend-images',
      repositoryName: (config.get('repositoryName') ?? 'backend-api').output(),
      region: region.output(),
      forceDelete: true.output(),
    );
    if (bootstrapRepository) {
      registerOutputs({
        'provider': 'aws'.output(),
        'region': region.output(),
        'container_repository_url': repository.repositoryUrl,
      });
      return;
    }

    final imageUri = config.require('imageUri');
    final bucketName =
        config.get('bucketName') ??
        'pulumi-dart-${pulumi.Deployment.instance.stackName}-uploads';
    final tableName =
        config.get('tableName') ??
        'pulumi-dart-${pulumi.Deployment.instance.stackName}-documents';

    final uploads = AwsObjectStore(
      'uploads',
      bucketName: bucketName.output(),
      region: region.output(),
      forceDestroy: true.output(),
    );
    final documents = AwsDocumentStore(
      'documents',
      tableName: tableName.output(),
      region: region.output(),
    );
    final service = AwsAppRunnerService(
      'backend-api',
      args: AwsAppRunnerServiceArgs(
        imageUri: imageUri.output(),
        serviceName: 'backend-api'.output(),
        region: region.output(),
        repository: repository,
        environment: pulumi.Output.all<dynamic>([uploads.name, documents.name])
            .apply<Map<String, String>>((values) {
              return {
                'UPLOAD_BUCKET_NAME': values[0] as String,
                'DOCUMENT_TABLE_NAME': values[1] as String,
              };
            }),
      ),
    );

    registerOutputs({
      'provider': 'aws'.output(),
      'region': region.output(),
      'upload_bucket_name': uploads.name,
      'document_store_name': documents.name,
      'backend_service_uri': service.url,
      'container_repository_url': service.repositoryUrl,
    });
  }
}
