# V2G - Voice to Gesture Interface

A comprehensive web application that converts speech to gesture representations, designed to assist the deaf community by providing visual gesture translations of spoken words and letters.

## Features

### 🎤 Real-time Speech Recognition
- Live voice input processing
- Continuous speech monitoring
- Multi-language support (English default)

### 🤟 Gesture Detection & Display
- **Pose Gestures**: Detects common gesture words like "hello", "bye", "yes", "no", "thank you", etc.
- **Alphanumeric Gestures**: Identifies letters (A-Z) and numbers (0-9) in speech
- Real-time image display of corresponding gestures
- Large, clear gesture images for better visibility

### 📊 Dataset Integration
- **Training Data**: Uses extensive gesture image datasets
- **Pose Categories**: 14 different gesture types (Hello, Bye, Yes, No, Perfect, Peace, Palm, OK, Stop, Thank You, Mute, Like, Dislike, Call)
- **Alphanumeric Categories**: Complete alphabet and numbers with multiple image variations

### 🔊 Accessibility Features
- Text-to-speech functionality
- Large, accessible UI components
- Real-time transcript display
- Visual feedback for speech recognition status

## Project Structure

```
V2G_interface/
├── backend/
│   ├── dataset/
│   │   ├── train/
│   │   │   ├── pose/
│   │   │   │   ├── Hello/
│   │   │   │   ├── Bye/
│   │   │   │   ├── Yes/
│   │   │   │   └── ... (other gestures)
│   │   │   └── alphanumeric/
│   │   │       ├── A/
│   │   │       ├── B/
│   │   │       └── ... (letters and numbers)
│   │   └── test/ (similar structure)
│   ├── routes/
│   │   ├── gesture.js (gesture analysis & serving)
│   │   └── ... (other routes)
│   └── index.js
└── frontend/
    ├── src/
    │   ├── pages/
    │   │   └── user/
    │   │       └── LiveSpeechWithGestures.js
    │   └── App.js
    └── package.json
```

## Setup Instructions

### Prerequisites
- Node.js (v16 or higher)
- npm or yarn package manager
- Modern web browser with microphone access
- MySQL database (for user management)

### Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Environment Configuration:**
   Create a `.env` file in the backend directory:
   ```env
   PORT=5000
   DB_HOST=localhost
   DB_USER=your_mysql_user
   DB_PASSWORD=your_mysql_password
   DB_NAME=v2g_database
   ```

4. **Start the backend server:**
   ```bash
   npm start
   ```
   The backend will run on `http://localhost:5000`

### Frontend Setup

1. **Navigate to frontend directory:**
   ```bash
   cd frontend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Start the development server:**
   ```bash
   npm start
   ```
   The frontend will run on `http://localhost:3000`

## Usage Guide

### Accessing the Voice to Gesture Interface

1. **Login/Register**: Create an account or login to access the application
2. **Navigation**: From the homepage, click on "Voice to Gesture" in the navigation menu
3. **Using the Interface**:
   - Click "Start Listening" to begin speech recognition
   - Speak naturally - the system will detect gesture words and letters
   - View real-time transcription in the transcript panel
   - Detected gestures appear automatically below with corresponding images
   - Click on any gesture image to view it in full size
   - Use "Stop Listening" to end the session
   - "Clear All" to reset the interface

### Supported Gestures

#### Pose Gestures (14 types):
- **Greetings**: Hello, Bye
- **Responses**: Yes, No
- **Emotions**: Like, Dislike
- **Actions**: Call, Stop, Mute
- **Expressions**: Perfect, Peace, Palm, OK, Thank You

#### Alphanumeric Gestures:
- **Letters**: A through Z
- **Numbers**: 0 through 9
- **Special**: Underscore (_)

### API Endpoints

#### Gesture Analysis
- `POST /api/gestures/analyze-text`
  - Analyzes text and returns detected gestures
  - Body: `{ "text": "hello world" }`

#### Image Serving
- `GET /api/gestures/image/:type/:gesture/:filename`
  - Serves gesture images from the dataset
  - Example: `/api/gestures/image/pose/Hello/Image_123.jpg`

#### Available Gestures
- `GET /api/gestures/available`
  - Returns all available gestures and their counts

#### Random Gesture Image
- `GET /api/gestures/random/:type/:gesture`
  - Returns a random image for the specified gesture

## Technology Stack

### Backend
- **Express.js**: Web application framework
- **Node.js**: JavaScript runtime
- **MySQL**: Database for user management
- **Multer**: File upload handling
- **CORS**: Cross-origin resource sharing

### Frontend
- **React**: User interface library
- **Material-UI**: Component library
- **React Router**: Client-side routing
- **Web Speech API**: Browser speech recognition

## Dataset Information

The application uses a comprehensive gesture image dataset:

- **Training Images**: Located in `backend/dataset/train/`
- **Test Images**: Located in `backend/dataset/test/`
- **Image Format**: JPG/JPEG files
- **Naming Convention**: Timestamped filenames (e.g., `Image_1671118293.jpg`)
- **Multiple Variations**: Each gesture has 20-100+ different image samples

## Browser Compatibility

- **Chrome**: Full support (recommended)
- **Firefox**: Full support
- **Safari**: Partial support (speech recognition may vary)
- **Edge**: Full support

**Note**: Microphone access permission is required for speech recognition.

## Troubleshooting

### Common Issues

1. **Speech Recognition Not Working**:
   - Ensure microphone permissions are granted
   - Check if using HTTPS (required for production)
   - Try using Chrome browser

2. **Images Not Loading**:
   - Verify backend server is running on port 5000
   - Check dataset folder permissions
   - Ensure image files exist in correct directory structure

3. **CORS Errors**:
   - Verify CORS is properly configured in backend
   - Check frontend is running on port 3000

### Performance Optimization

- Images are served directly from the filesystem
- Maximum 5 images per gesture for faster loading
- Gesture detection uses efficient text parsing algorithms
- Real-time analysis with minimal latency

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License.

## Support

For support or questions:
- Create an issue in the repository
- Contact the development team

## Acknowledgments

- Gesture dataset contributors
- Deaf community for feedback and testing
- Open source community for libraries and tools used 