# Paperoni

*Research Discovery and Annotation.*

## About
This application developed as a phase 2 requirement of IRIS recruitment at NITK allows users to discover and manage research papers.
**Affirmatin:** AI use is within the purview stated by the recruitment co-ordinaters.
Further details are avilable below:
## Features

### Discovery
- Search for research papers.
- View paper information.
- Cache fetched papers locally.
- Handle loading, empty and error states.
### Papers
- Save research papers for later access.
- Locally access it's information.
- Search and organise papers.
### Archive
- Create personal research records linked to papers.
- View, edit and delete.
- Maintain notes, tags, ratings and reading status.

## Screenshots
![Discovery](Demos/flutter_05.png)
![Papers](Demos/flutter_08.png)
![Archive](Demos/flutter_09.png)
![Handling Offline](Demos/flutter_07.png)
## Tools
The app uses Flutter as the application framework and is coded in Dart fetches research paper data from OpenAlex using a private API key + Hive CE for local persistance 
## Project Structure
```text
lib/
├── models/
├── repos/
├── screens/
├── services/
├── utils/
└── main.dart
```
- `models/` contains data model and hive adapters.
- `repos/` contains data access operations.
- `screens/` self-explainatory.
- `services/` for API
- `utils/`  for utilities
## Getting Started

### Prerequisites
- Flutter SDK
- Dart SDK
- Android device or emulator
- OpenAlex API key
### Installation
1. Clone the repository and switch to the `phase-2` branch.
2. Navigate to the Paperoni project directory:
```bash
cd solutions/phase-2/Paperoni
```
3. Install the dependencies:
```bash
flutter pub get
```
### API Configuration
Create a file named `.env.json` inside `lib/`.
```json
{
  "APIkey": "YOUR_OPENALEX_API_KEY"
}
```
**The file is excluded from version control through `.gitignore`.**
### Run the Application
```bash
flutter run --dart-define-from-file=lib/.env.json
```
## API Documentation

### OpenAlex API
Paperoni uses the OpenAlex API to retrieve research works
and their associated metadata.
[Documentation](https://docs.openalex.org/)

- Method used is GET
- Endpoint is `https://api.openalex.org/works` 

#### Parameters
The parameters involved here are relatively simple, two String parameters  `search` which is a placeholder for query for research works and `api_key` for OpenAlex API authentication key.
#### Example Request
```text
GET https://api.openalex.org/works?search=machine%20learning&api_key=YOUR_API_KEY
```
#### Example Response
```json
{
  "results": [
    {
      "id": "https://openalex.org/W...",
      "display_name": "Example Research Paper",
      "publication_year": 2025,
      "abstract_inverted_index": null
    }
  ]
}
```
#### Response Processing
- Extract the list from `results`.
- Convert API data to `Paper` objects.
- Reconstruct abstracts from the inverted index when available.
- Cache fetched papers using Hive.
- Handle missing or null fields without crashing.
#### Errors and Rate Limits
The application also handles unsuccessful requests and displays
appropriate feedback to the user.
| Condition | Behaviour |
|-----------|-----------|
| Empty results | Display an empty state |
| Network failure | Use available cached data and display feedback |
| Rate limit exceeded | Inform the user and allow a later retry |
| Missing paper metadata | Handle missing values safely |

OpenAlex API usage policy:
>Basic use is free. A free API key raises your daily budget 10×, and heavier use is pay-as-you-go

## Local Storage
Paperoni uses Hive CE for persistent local storage.As such `papersBox` Stores cached paper data and`recordsBox` stores user-created research records.
### Data Models
**Paper**: Represents research paper metadata obtained from OpenAlex.
**Record**: Represents user-created research information associated
with a paper.
The models use typed Hive adapters to support storing and
retrieving custom objects.
### CRUD Operations (Hive Fundamentals)
| Operation | Description |
|-----------|-------------|
| Create | Create a research record |
| Read | Retrieve and view stored records |
| Update | Modify existing research records |
| Delete | Remove a research record |
## Offline Behaviour
You can search and view cached papers along with creating new or editing and deleting existing research records.
Thus, The application separates online data retrieval from local
data management.When an API request fails because of a connection issue,
the application can fall back to locally cached papers.
## My Decisions
- Coming up with the project Idea.
- Determining the entire UI
- deciding the palatte (though exact hex codes and names were provided by AI)
- the layout of the repo
- README structure and writing.
## AI Usage
- Understanding Flutter and Dart concepts along with Hive.
- Discussions that lead to decisions
- Debugging.
## Future Improvements
- Infinite scrolling.
- Additional research organisation features.
- Searching on more than 1 APIs.
- LLM integration
- Reccomendations.
- For You page