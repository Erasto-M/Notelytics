import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:notelytics/app/app.locator.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:notelytics/services/local_storage_service.dart';
import 'package:notelytics/services/cloud_sync_service.dart';
import 'package:notelytics/services/a_service.dart';
import 'package:notelytics/services/document_extractor_service.dart';
import 'package:notelytics/services/connectivity_service.dart';
import 'package:notelytics/services/authentication_service.dart';
// @stacked-import

import 'test_helpers.mocks.dart';

@GenerateMocks(
  [],
  customMocks: [
    MockSpec<NavigationService>(onMissingStub: OnMissingStub.returnDefault),
    MockSpec<BottomSheetService>(onMissingStub: OnMissingStub.returnDefault),
    MockSpec<DialogService>(onMissingStub: OnMissingStub.returnDefault),
    MockSpec<LocalStorageService>(onMissingStub: OnMissingStub.returnDefault),
    MockSpec<CloudSyncService>(onMissingStub: OnMissingStub.returnDefault),
    MockSpec<AService>(onMissingStub: OnMissingStub.returnDefault),
    MockSpec<DocumentExtractorService>(
        onMissingStub: OnMissingStub.returnDefault),
    MockSpec<ConnectivityService>(onMissingStub: OnMissingStub.returnDefault),
    MockSpec<AuthenticationService>(onMissingStub: OnMissingStub.returnDefault),
// @stacked-mock-spec
  ],
)
void registerServices() {
  getAndRegisterNavigationService();
  getAndRegisterBottomSheetService();
  getAndRegisterDialogService();
  getAndRegisterLocalStorageService();
  getAndRegisterCloudSyncService();
  getAndRegisterAService();
  getAndRegisterDocumentExtractorService();
  getAndRegisterConnectivityService();
  getAndRegisterAuthenticationService();
// @stacked-mock-register
}

MockNavigationService getAndRegisterNavigationService() {
  _removeRegistrationIfExists<NavigationService>();
  final service = MockNavigationService();
  locator.registerSingleton<NavigationService>(service);
  return service;
}

MockBottomSheetService getAndRegisterBottomSheetService<T>({
  SheetResponse<T>? showCustomSheetResponse,
}) {
  _removeRegistrationIfExists<BottomSheetService>();
  final service = MockBottomSheetService();

  when(
    service.showCustomSheet<T, T>(
      enableDrag: anyNamed('enableDrag'),
      enterBottomSheetDuration: anyNamed('enterBottomSheetDuration'),
      exitBottomSheetDuration: anyNamed('exitBottomSheetDuration'),
      ignoreSafeArea: anyNamed('ignoreSafeArea'),
      isScrollControlled: anyNamed('isScrollControlled'),
      barrierDismissible: anyNamed('barrierDismissible'),
      additionalButtonTitle: anyNamed('additionalButtonTitle'),
      variant: anyNamed('variant'),
      title: anyNamed('title'),
      hasImage: anyNamed('hasImage'),
      imageUrl: anyNamed('imageUrl'),
      showIconInMainButton: anyNamed('showIconInMainButton'),
      mainButtonTitle: anyNamed('mainButtonTitle'),
      showIconInSecondaryButton: anyNamed('showIconInSecondaryButton'),
      secondaryButtonTitle: anyNamed('secondaryButtonTitle'),
      showIconInAdditionalButton: anyNamed('showIconInAdditionalButton'),
      takesInput: anyNamed('takesInput'),
      barrierColor: anyNamed('barrierColor'),
      barrierLabel: anyNamed('barrierLabel'),
      customData: anyNamed('customData'),
      data: anyNamed('data'),
      description: anyNamed('description'),
    ),
  ).thenAnswer(
    (realInvocation) =>
        Future.value(showCustomSheetResponse ?? SheetResponse<T>()),
  );

  locator.registerSingleton<BottomSheetService>(service);
  return service;
}

MockDialogService getAndRegisterDialogService() {
  _removeRegistrationIfExists<DialogService>();
  final service = MockDialogService();
  locator.registerSingleton<DialogService>(service);
  return service;
}

MockLocalStorageService getAndRegisterLocalStorageService() {
  _removeRegistrationIfExists<LocalStorageService>();
  final service = MockLocalStorageService();
  locator.registerSingleton<LocalStorageService>(service);
  return service;
}

MockCloudSyncService getAndRegisterCloudSyncService() {
  _removeRegistrationIfExists<CloudSyncService>();
  final service = MockCloudSyncService();
  locator.registerSingleton<CloudSyncService>(service);
  return service;
}

MockAService getAndRegisterAService() {
  _removeRegistrationIfExists<AService>();
  final service = MockAService();
  locator.registerSingleton<AService>(service);
  return service;
}

MockDocumentExtractorService getAndRegisterDocumentExtractorService() {
  _removeRegistrationIfExists<DocumentExtractorService>();
  final service = MockDocumentExtractorService();
  locator.registerSingleton<DocumentExtractorService>(service);
  return service;
}

MockConnectivityService getAndRegisterConnectivityService() {
  _removeRegistrationIfExists<ConnectivityService>();
  final service = MockConnectivityService();
  locator.registerSingleton<ConnectivityService>(service);
  return service;
}

MockAuthenticationService getAndRegisterAuthenticationService() {
  _removeRegistrationIfExists<AuthenticationService>();
  final service = MockAuthenticationService();
  locator.registerSingleton<AuthenticationService>(service);
  return service;
}
// @stacked-mock-create

void _removeRegistrationIfExists<T extends Object>() {
  if (locator.isRegistered<T>()) {
    locator.unregister<T>();
  }
}
