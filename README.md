# 🎓 Oracle APEX GenAI RAG - NYC High Schools Application
> 🏆 **3rd Place Winner — Oracle Hackathon 2026**

A modern **Progressive Web Application (PWA)** built with **Oracle APEX 24.2**, powered by **Oracle 26 AI**, **OCI Generative AI**, and **Retrieval-Augmented Generation (RAG)** technology for intelligent school recommendations and information retrieval.

---

## 📋 Table of Contents

- [Features](#-features)
- [Technology Stack](#-technology-stack)
- [Architecture](#-architecture)
- [Project Structure](#-project-structure)
- [Installation & Setup](#-installation--setup)
- [Configuration](#-configuration)
- [Database Schema](#-database-schema)
- [AI & RAG Pipeline](#-ai--rag-pipeline)
- [Deployment](#-deployment)
- [API Endpoints](#-api-endpoints)
- [Security](#-security)
- [Development](#-development)
- [Contributing](#-contributing)
- [License](#-license)

---

## ✨ Features

### 🤖 AI-Powered Intelligence
- **Generative AI Integration**: Powered by OCI Generative AI (Llama 3.3 70B model)
- **RAG Pipeline**: Retrieval-Augmented Generation for accurate, contextual responses
- **Vector Search**: Native Oracle Vector Search with ONNX embeddings
- **AI Chatbot**: Interactive "Learn More" assistant for school queries

### 🔍 Smart School Discovery
- **Search & Browse**: Intuitive card-based school browsing interface
- **Vector-based Search**: Semantically intelligent school information retrieval
- **Detailed Profiles**: Comprehensive school data including:
  - Attendance and graduation rates
  - Sports programs and extracurricular activities
  - Neighborhood and borough information
  - DBN (Department of Education number)

### 📱 Progressive Web App (PWA)
- **Installable**: Add to home screen on mobile and desktop
- **Offline Support**: Works in offline mode
- **Push Notifications**: Real-time application status updates
- **Standalone Display**: Full-screen immersive experience

### 🔐 Security & User Management
- **Oracle APEX Authentication**: Secure account management
- **Session Management**: Checksummed session protection
- **User Preferences**: Personalized settings and notification preferences
- **Deep-link Protection**: Referrer policy enforcement

### 📧 Communication Features
- **Parent Email System**: AI-generated personalized emails to schools
- **Application Tracking**: Track application submissions and status
- **Notification Preferences**: User-controlled notification settings

---

## 💻 Technology Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | Oracle APEX 24.2, HTML5, CSS3, JavaScript |
| **Backend** | PL/SQL, SQL, Oracle Database |
| **Database** | Oracle Database 21c+ (with 26 AI support) |
| **AI/LLM** | OCI Generative AI (Llama 3.3 70B) |
| **Vector DB** | Oracle 26 AI + ONNX Model |
| **Vector Search** | Native Oracle Vector Search (Cosine Distance) |
| **PWA** | Oracle APEX PWA Framework |
| **Authentication** | Oracle APEX Accounts |
| **External APIs** | OCI GenAI, Push Notifications |

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    PWA Frontend (APEX)                  │
│         (Search, Learn More AI, Apply Forms)            │
└──────────────────┬──────────────────────────────────────┘
                   │
        ┌──────────┴──────────┐
        │                     │
    ┌───▼────────┐    ┌──────▼────────┐
    │ SQL Queries│    │ PL/SQL Logic  │
    └───┬────────┘    └──────┬────────┘
        │                     │
    ┌───▼─────────────────────▼────┐
    │  Oracle Database APEX (950)   │
    │  ├─ HIGHSCHOOLS              │
    │  ├─ HIGH_SCHOOL_INFO (Vector)│
    │  └─ NYC_SCHOOLS_APPS         │
    └───┬────────────┬──────────────┘
        │            │
    ┌───▼────┐   ┌───▼──────────────┐
    │Oracle  │   │OCI GenAI Service │
    │26 AI   │   │(Llama 3.3 70B)   │
    │ONNX    │   │                  │
    │Model   │   │(RAG Endpoint)    │
    └────────┘   └──────────────────┘

RAG Pipeline:
Query → Vector Search (Oracle ONNX) → Context Retrieval → LLM → Response
```

---

## 📁 Project Structure

```
oracle-26ai-rag-gemini-app/
├── install.sql                          # Main deployment script
├── application/                         # Oracle APEX SQL definitions
│   ├── create_application.sql          # App initialization
│   ├── delete_application.sql          # App cleanup
│   ├── pages/                          # Application pages
│   │   ├── page_00001.sql             # Home - School Browse
│   │   ├── page_00002.sql             # Learn More (AI Chatbot)
│   │   ├── page_00003.sql             # Apply (Forms)
│   │   ├── page_20000.sql             # Settings
│   │   └── page_20010.sql             # Notifications
│   └── shared_components/
│       ├── ai_config/                 # AI Configuration
│       │   ├── learn_more_ai.sql      # Chatbot AI config
│       │   └── generate_text_ai.sql   # Email generator AI
│       ├── security/                  # Authentication
│       │   ├── authentications/
│       │   └── authorizations/
│       ├── navigation/                # Navigation components
│       ├── user_interface/            # Theme & templates
│       └── logic/                     # Application logic
├── workspace/                          # Workspace configuration
│   ├── credentials/                   # OCI credentials
│   ├── remote_servers/                # GenAI & Vector DB config
│   └── vector_providers/              # Vector search config
├── readable/                           # Human-readable YAML versions
│   ├── application/
│   └── workspace/
├── requirements.txt                    # Python dependencies
├── README.md                           # This file
└── .gitignore                          # Git ignore rules
```

---

## 🚀 Installation & Setup

### Prerequisites

- **Oracle Database 21c or later** (with Oracle 26 AI support)
- **Oracle APEX 24.2 or later**
- **OCI Account** with Generative AI service enabled
- **Python 3.9+** (optional, for external integrations)
- **Git** for version control
- **SQL*Plus or SQLDeveloper** for script execution
- **Network connectivity** to OCI services

### Step 1: Clone the Repository

```bash
git clone https://github.com/dinnyhub/oracle-26ai-rag-gemini-app
cd oracle-26ai-rag-gemini-app
```

### Step 2: Database Setup

Connect to your Oracle Database as APEX_ADMIN or equivalent:

```bash
sqlplus username/password@database
```

Execute the installation script:

```sql
@install.sql
```

This will:
1. Create the APEX application #950
2. Create and populate database tables
3. Configure vector search with ONNX models
4. Set up OCI GenAI integration
5. Deploy all pages and UI components
6. Configure push notifications

### Step 3: OCI Configuration

Update OCI credentials in `workspace/credentials/oci_genai.sql`:

```sql
-- Configure with your OCI details
UPDATE gen_ai_credentials SET
  api_key = 'YOUR_OCI_PRIVATE_KEY',
  oci_user_ocid = 'YOUR_OCI_USER_OCID',
  oci_tenancy_ocid = 'YOUR_OCI_TENANCY_OCID',
  oci_compartment_ocid = 'YOUR_COMPARTMENT_OCID'
WHERE credential_name = 'oci_genai';
```

### Step 4: Load Data

Import NYC High Schools data:

```bash
sqlplus username/password@database @application/create_application.sql
```

### Step 5: Verify Installation

1. Open Oracle APEX
2. Navigate to Application 950
3. Test the Home page (Page 1) - Should display school cards
4. Test AI Chatbot (Page 2) - Ask a school-related question
5. Verify notifications settings (Page 20010)

---

## ⚙️ Configuration

### OCI Generative AI Setup

**File**: `workspace/remote_servers/oci_genai.sql`

```
Provider: OCI Generative AI
Endpoint: https://inference.generativeai.us-chicago-1.oci.oraclecloud.com
Model: meta.llama-3.3-70b-instruct
Mode: ON_DEMAND
Serving Mode: SHARED
```

**Configuration Steps**:
1. Create OCI GenAI service in your OCI console
2. Create API signing key pair
3. Update credentials in `workspace/credentials/oci_genai.sql`
4. Test connectivity with `SELECT apex_ai.generate_text(...)`

### Vector Search Configuration

**File**: `readable/application/shared_components/search_configs.yaml`

```yaml
Vector Provider: DB ONNX Model
Model: DOC_MODEL
Vector Table: HIGH_SCHOOL_INFO
Search Type: Oracle Vector Search
Distance Metric: Cosine
```

**ONNX Model Setup**:
1. Load pre-trained ONNX model: `DOC_MODEL`
2. Create embeddings for `HIGH_SCHOOL_INFO` table
3. Configure vector index on `CHUNK_V` column

### Push Notifications

**File**: `workspace/credentials/app_950_push_notifications_credentials.sql`

Configure push notification provider:
- Enable in Build Options
- Add provider credentials
- Update notification server endpoint

---

## 🗄️ Database Schema

### HIGHSCHOOLS Table
```sql
HIGHSCHOOLS (
  SCHOOL_ID        NUMBER PRIMARY KEY,
  SCHOOL_NAME      VARCHAR2(255),
  BOROUGH           VARCHAR2(50),
  NEIGHBORHOOD      VARCHAR2(100),
  DBN               VARCHAR2(10),
  ATTENDANCE_RATE   NUMBER,
  GRADUATION_RATE   NUMBER,
  SCHOOL_SPORTS    VARCHAR2(1000),
  ...additional fields
)
```

### HIGH_SCHOOL_INFO Table (Vector Index)
```sql
HIGH_SCHOOL_INFO (
  ID                NUMBER PRIMARY KEY,
  SCHOOL_ID         NUMBER FOREIGN KEY,
  CHUNK_V           VECTOR(768),        -- ONNX embeddings
  CHUNK_C           CLOB                -- Text content
)
```

### NYC_SCHOOLS_APPS Table
```sql
NYC_SCHOOLS_APPS (
  APPLICATION_ID    NUMBER PRIMARY KEY,
  STUDENT_NAME      VARCHAR2(255),
  PARENT_NAME       VARCHAR2(255),
  SCHOOL_ID         NUMBER FOREIGN KEY,
  SUBMISSION_DATE   DATE,
  STATUS            VARCHAR2(50)
)
```

---

## 🤖 AI & RAG Pipeline

### Learn More AI (Chatbot)

**Configuration**: `application/shared_components/ai_config/learn_more_ai.sql`

**Flow**:
1. User asks question → APEX CHAT component
2. Query vectorized and sent to Oracle Vector Search
3. Top-K relevant school documents retrieved
4. Context + Question → OCI GenAI (Llama 3.3)
5. Response generated and displayed

**System Prompt**:
```
You are an intelligent assistant for NYC high school selection.
Answer questions based on provided school information.
Be helpful, accurate, and conversational.
```

### Generate Text AI (Email Generator)

**Configuration**: `application/shared_components/ai_config/generate_text_ai.sql`

**Flow**:
1. Parent initiates email to school
2. PL/SQL function invokes GenAI with context:
   - School ID
   - Parent Name
   - Student Name
3. AI generates personalized email
4. Email reviewed before sending

**Context Parameters**:
```sql
school_id       - Target school identifier
parent_name     - Sender's name
student_name    - Student information
```

### RAG Pipeline Architecture

```
Step 1: Query Understanding
  Input: User question
  Process: Vectorization (ONNX model)
  Output: Query vector (768 dimensions)

Step 2: Vector Search
  Input: Query vector
  Database: HIGH_SCHOOL_INFO table
  Metric: Cosine similarity
  K: Top 5 results
  Output: Relevant school chunks

Step 3: Context Assembly
  Input: Retrieved chunks + Original query
  Process: Format into prompt template
  Output: Enhanced prompt with context

Step 4: LLM Generation
  Input: Enhanced prompt
  Model: Llama 3.3 70B (OCI)
  Process: Generate response
  Output: Contextual AI response
```

---

## 📦 Deployment

### Development Deployment

1. **Local Testing**:
```bash
sqlplus admin/password@local_db @install.sql
```

2. **Verify Components**:
- Check APEX application #950 loads
- Test pages: Home, Learn More, Apply
- Verify AI responses

### Production Deployment

1. **Pre-deployment Checklist**:
- [ ] OCI credentials configured securely
- [ ] Vector search tested and indexed
- [ ] AI model endpoints accessible
- [ ] Database backups created
- [ ] Network connectivity verified

2. **Deploy to Production**:
```bash
sqlplus admin/password@prod_db @install.sql
```

3. **Post-deployment Verification**:
- [ ] Application loads without errors
- [ ] Search returns results
- [ ] AI chatbot responds correctly
- [ ] Push notifications functional
- [ ] User authentication working

---

## 🔌 API Endpoints

### APEX AI Generation Endpoint

```sql
-- Generate text using GenAI
SELECT apex_ai.generate_text(
  p_prompt => 'Generate an email for school ' || school_id,
  p_ai_service => 'OCI_GENAI',
  p_ai_config => 'GENERATE_TEXT_AI'
) AS generated_email
FROM dual;
```

### Vector Search Endpoint

```sql
-- Search similar documents
SELECT id, school_id, similarity
FROM high_school_info
WHERE similarity(chunk_v, vector_embed('DOC_MODEL', :query), 'COSINE') > 0.75
ORDER BY similarity DESC
FETCH FIRST 5 ROWS ONLY;
```

---

## 🔐 Security

### Authentication
- **Type**: Oracle APEX Accounts
- **Protection**: Session checksums (SH512)
- **Method**: Form-based login on Page 0

### Authorization
- **Admin Rights**: Role-based access control
- **Application Settings**: Secure parameter storage
- **Deep-link Security**: Disabled for sensitive operations

### Data Protection
- **Credentials**: Encrypted in workspace credentials
- **API Keys**: Stored securely, never logged
- **User Data**: Scoped to authenticated sessions
- **Referrer Policy**: `strict-origin` for external requests

### OCI Security
- **API Signing**: Key pair authentication
- **HTTPS Only**: Encrypted communication
- **Compartment Isolation**: Tenant-scoped resources
- **Audit Logging**: All GenAI calls logged

---

## 🛠️ Development

### Project Structure Overview

- **SQL Files**: Database and APEX component definitions
- **YAML Files**: Human-readable versions of SQL for version control
- **Installation Flow**: `install.sql` → `create_application.sql` → Component SQL files

### Development Workflow

1. **Modify Pages**:
   - Edit: `application/pages/page_XXXXX.sql`
   - Test in APEX IDE
   - Export YAML version to `readable/application/pages/`

2. **Update AI Configs**:
   - Edit: `application/shared_components/ai_config/*.sql`
   - Verify SQL syntax
   - Test with sample queries

3. **Extend Database Schema**:
   - Add tables to `application/create_application.sql`
   - Create corresponding vector indexes if needed
   - Update import scripts

### Testing

```bash
# SQL Syntax Validation
sqlfluff parse application/pages/*.sql

# Connection Test
sqlplus username/password@database @test_connection.sql

# APEX Application Load Test
Navigate to: http://your-apex-server/apex/f?p=950:1
```

### Local Development Setup

```bash
# 1. Clone repo
git clone <repo-url>
cd oracle-26ai-rag-gemini-app

# 2. Create local DB (Docker optional)
docker run -d -e ORACLE_PWD=YourPassword \
  -p 1521:1521 \
  gvenzl/oracle-xe:latest

# 3. Install application
sqlplus sys/YourPassword@localhost:1521/XE as sysdba @install.sql

# 4. Access application
# Open: http://localhost:8080/apex
```

---

## 📚 Documentation Files

- **install.sql**: Main deployment orchestration
- **readable/**: YAML versions for better readability and version control
- **application/**: All APEX component definitions
- **workspace/**: Configuration and credentials

---

## 🐛 Troubleshooting

### AI Responses Not Working
- [ ] Check OCI credentials are valid
- [ ] Verify network connectivity to OCI
- [ ] Check GenAI model availability
- [ ] Review APEX application logs

### Vector Search Returns No Results
- [ ] Verify ONNX model loaded
- [ ] Check HIGH_SCHOOL_INFO table populated
- [ ] Verify vector index created
- [ ] Test with simple queries first

### Application Won't Load
- [ ] Verify APEX workspace exists
- [ ] Check database user permissions
- [ ] Review install.sql execution output
- [ ] Check APEX logs: `/oracle/apex/logs/`

### Push Notifications Not Working
- [ ] Verify credentials configured
- [ ] Check browser notification permissions
- [ ] Test notification endpoint connectivity
- [ ] Review browser console for errors

---

## 🤝 Contributing

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** changes (`git commit -m 'Add amazing feature'`)
4. **Push** to branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Guidelines
- Follow Oracle APEX naming conventions
- Add comments to complex SQL logic
- Update YAML files alongside SQL modifications
- Test thoroughly before submitting PR

---

## 📄 License

This project is licensed under the **MIT License** - see the LICENSE file for details.

---

## 📞 Support & Contact

- **Issues**: [GitHub Issues](https://github.com/dinnyhub/oracle-26ai-rag-gemini-app/issues)
- **Email**: dinesh.p.2001297@gmail.com
- **Documentation**: See `/readable/` for detailed component documentation

---

## 🙏 Acknowledgments

- Oracle APEX team for excellent PWA support
- OCI Generative AI service for powerful LLM capabilities
- Oracle Vector Search for semantic similarity matching
- NYC Department of Education for school data

---

## 📊 Application Stats

- **Application ID**: 950
- **Pages**: 5+ (Home, Learn More, Apply, Settings, Notifications)
- **AI Configs**: 2 (Learn More, Generate Text)
- **Database Tables**: 3+ (Schools, Vector Index, Applications)
- **Vector Dimensions**: 768 (ONNX embeddings)
- **LLM Model**: Llama 3.3 70B Instruct
- **Supported Users**: Unlimited (PWA-enabled)

---

**Last Updated**: 2026-05-23  
**Version**: 1.0.0  
**Status**: Production Ready ✅