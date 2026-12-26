# Writeup Phase 2

This i will use as a log of daily learning process to make it sufficiently detailed

>21nd Dec
- Revised Asynchronus classes `Future<T>`, `async`, `await`, `Future.wait()` and `.then()`.
- Briefly, `Future<T>` declares a class whose return value or implementation will be available in the fututre
- Eventhough `async` makes the class asynchronus, it isn't until `await` is encountered that the asynchronusity is actually put into action.
- we also have `.then()` which has a similar functionality as that of `await` it registers a callback when a desired action is fullfilled
- `Future.wait()` prevents sequential running and `Future.delayed()` delays by the mentioned duration.(**Concurrency**)
- `try` is usedto fetch a http using `http.get()` and adding a `.timeout()` helps u define a timeouterror bound.
- `catch()` and specifically `catch(e)` lets u display an error message.(you may also capture `stackTrace` or use `fetchData().catchError((e)` which is a different method from `catch(e)` altogether.)
- `finally` always executes.

Then i implemented the code, things i learned here:
- Homescreen only requires a key to be passed but a homepage also requires a title.
- the `() {   }` code block inside the `setState((){  })` is also an **anonymous function** also called **lamda** which is basically an inline function with no return type.(remeber `VoidCallback` ?)- also remember setstate triggers a rebuild.
- In hindsight this was simple polymorphism( and hence substitutability ) but notice : `createState()` returns `_HomeScreenState` even tho `State<HomeScreen>` is also its superclass.

>22nd Dec

- `Padding()` vs `Center()`: Padding provides space around its child(it can have only **one direct child** however that one child can have multiple children) and `Center()` puts the available text to the center of the available space.
- `children` are are accepted by multi class widgets such as column or row.
- For a column the vertical axis is the main axis and the horizontal axis as the Cross axis(opposite in row).
- `SizedBox` is primarily used for fixed dimensions and spacing, whereas `Container` additionally supports decoration and other layout stuff.
- When using Googlefonts, `TextStyle` is created at runtime and therefore cannot be passed to a `const` constructor.
- Also, in the models part, `fields` is `final` because metadata cannot be changed.
- `?` is the optional metadata(rating).
- `required` are mandatory constructor arguments this appeared in phase 1 asw just repeating for consitency.
- in the `utils` folder themes are stored basically defining the colour palattes and so on
- `tags = const []` provides an immutable empty list by default, so to assign new tags this needs handing.

>This mostly concludes the Basic-UI skeleton part.
 
>23rd Dec 
 ## Hive CE
 This is what we call local **persistance**.
 I will be using Hive's new **GenerateAdapters** approach.
 - Understand that Hive is a **Local NoSQL key value Database**.
 - Four fundamental database operations are called **CURD**
 - A **Box** is a persistant map.
| Operation | Purpose | Hive CE Method |
|---|---|---|
| Create | Adds a new key-value pair to a Box. | `box.put(key, value)` |
| Read | Retrieves a value using its key. | `box.get(key)` |
| Update | Modifies an existing value associated with a key. | `box.put(key, updatedValue)` |
| Delete | Removes an entry from a Box using its key. | `box.delete(key)` |

- Notice the asynchronus nature of `put()` and `openBox()`( `openBox()` (which returns a Box objects through the future class eg: `var box=  await Hive.openBox<t>('xyz')` this returns a `Future<Box>` data type) does two things : If the box already exists it makes it accesible and if it doesn't it creates it. )
- Notice that the data type mayor may not be mentioned but it is recommended for type saftey.

| Method | Purpose |
|---|---|
| `box.delete(key)` | Deletes a specific entry (using its key). |
| `box.clear()` | Deletes all entries while keeping the Box open(EMPTY BOX OPEN). |
| `box.deleteFromDisk()` | Deletes the Box and its stored data from disk. |
| `box.close()` | Closes the Box without deleting its data. |

Now, an adapter is basically a translator between my Dart class and and Hive's storage format.
It has two fundamental operations: Write and Read.
- the`.g` in `hive_generators.g.dart` stands for generated.(similarily there is: `.freezed.dart` and `.gr.dart`).

Note: YAML Ain't Markup Language(YAML) is a human-readable format for storing structured configuration.

now undertand the feature `extension X on Y` and both mixin(optionally) and extension use the `on` keyword.In mixin `on` restrictsthe appicability of a mixin on a certain class,here extension adds a feature X to Y without modifying Y.

We also make our main asyncronous now and to do this its type is chaged to `Future<void>` and along with that we add `WidgetsFlutterBinding.ensureInitialized()` to main.(this binds the flutter in order to ensure instialisation and thus asynchronusity).

Lets define a **Repository** now, it is a middleman between between my app and the database.It has 3 major functions as i have encountered in my code:
- Save
- Retrieve
- Deleted

Now,When connecting main to repos we encounter something called:
**Dependency Injection** : instead of each screen creatingits own repo the instance is created by Myhomescreen only.

Reminders from before:
- `?` makes allows the return o to be null and `xyz ?? fallback` provides a fallback if null is returned.
- Also please readily differentitate between a `static` method and an instance method.
- and `late` keyword which is basically a promise of intialization.

## OpenAlex API integration.
An API call sends back two responses **status code** and **body**.
- Reminder: `..` is called the cascade operator.
- `mounted` checks whether the state still exists after the asynchronous API request finishes.
- Postponing the key integration for now working otherwise.

RESUMING UI......
>24 Dec:

- `onChanged`: callsback when input changes
- `intialValue`: tells about the intial value of a form field.
- `double.infinity` allows a widget to occupy maximum available width
- `childrenPadding` like gives padding around expanded.
- `minLines`\ `maxLines` controls the height of multiline text fields.
Most importantly, **ExpansionTile**: allows on screen expansion
along with that the following widgets:
- `DropdownButtonFormField`	Selecting reading status and rating.
- `TextFormField`	Entering research notes and tags.
- `ElevatedButton.icon`	The Save to Library button.
- `SnackBar`	Displaying save confirmations and duplicate-save warnings.
- `.where()`	Filters a collection based on a condition.

- `showDialog<T>()`	Displays a dialog and can return a value.
- `AlertDialog`	Creates a confirmation dialog.
-  `Navigator.pop(context, true)`	Closes a dialog and returns a result.
- `IconButton`	Creates an icon-based action button.
- `OutlinedButton.icon`	Creates an outlined button with an icon.
Cascade operator ..	Calls methods on an object and returns that object.
Also, understanding local filtering versus API search. Your Papers tab now searches your already-saved data without making another internet request.
.any() .trim() .toLowerCase() all of these are search improvement techniques
Concluding the UI part mostly,

Now for the api
1. went to openalex
2. made account
3. took the key
3. embbed in a json
5. put the json in the gitignore
and make the changes in openalex.dart reflecting this


