level 1:
1. data im memory is lost when the app is closed or device is restart because token becomes "null".. but persisting it on the device ensures they are not lost where data in storage 

2. **shared preferences: data is stored in the form ( key_value) .. this data is small and simple but important data must be stored in (flutter secure storage) for example.
**file: when storage a temporary files, images, text, JSON files.
**local database: organized storage and a large, interconnected data.. used when we need to perform searches or use an app offline 

3. main is a good place to read the token because the main defines the widgets tree and reading the token determines the initial screen.
making main async allows for use await , because load data from local storage takes time.
WidgetsFlutterBinding: channel between the device system and Dart code .. WidgetsFlutterBinding.ensureInitialized(): beacause shared preferences needs to communicate with the system and use await so this channel to pre configuration.


level 2:
1. in shared perferences data is stored in a text-based format that is not disigned to be encrypted or protected against being read on compromised divices
Android: /data/data/package_mame/shared_prefs/file_name.xml
IOS: app_sandbox/library/Preferences/bundle_id.plist

2. flutter secure storage protect the data: data is encrypted before being written to the disk, and the encryption keys are kept completly isolated from the operating system and other applications 
Keychain: encrypted vault is integrated into IOS system to store passwords and tokens with the highist level of security.. each application has its own dedicated and locked space managed by the kaychain.
Keystore/ EncryptedSharedPreferences: EncryptedSharedPreferences is a secure and locked from shared preference ... asks for a key from keystore to lock the SharedPreferences's content and encrypt it for incomprehensible codes.

3. data belong in secure storage: tokens _ API secrets 
 data dont belong in secure storage: theme _ language 
 
 level 3:
 1. a tool for shared apps components.. registred once in a single location (setupLocator()) and whenever a class requires a specific servic, it requets it from the locator
 problems it solves: avoid creatingredundant objects.. facilitate modifications by keeping them in a single, specific location.
 
 2. registerSingleton: object is created immediately when (setupLocator()) is invoked at app startup.. in a single instance is returned each time it is requested.. suitable when we want to prepare an object at app startup
 
 registerLazySingleton: object is created the first time someone requests it..in a single instance is returned each time it is requested..frees up memory resources 
 
 registerFactory: each time we request this type of locator, a new instance is created suitable for short lived objects or those that maintain a unique state for each request
 
 registerLazySingleton fits our services 
 
 3. a global variable can be modified from anywhere within a project .. if its value changes, it is impossible to determine who modified it 