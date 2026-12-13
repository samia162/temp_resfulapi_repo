level 1:
1. data im memory is lost when the app is closed or device is restart because token becomes "null".. but persisting it on the device ensures they are not lost where data in storage 

2. **shared preferences: data is stored in the form ( key_value) .. this data is small and simple but important data must be stored in (flutter secure storage) for example.
**file: when storage a temporary files, images, text, JSON files.
**local database: organized storage and a large, interconnected data.. used when we need to perform searches or use an app offline 

3. main is a good place to read the token because the main defines the widgets tree and reading the token determines the initial screen.
making main async allows for use await , because load data from local storage takes time.
WidgetsFlutterBinding: channel between the device system and Dart code .. WidgetsFlutterBinding.ensureInitialized(): beacause shared preferences needs to communicate with the system and use await so this channel to pre configuration.

