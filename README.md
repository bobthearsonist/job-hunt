# Job Hunt Repository

This repository contains various tools and systems for job hunting activities, organized into separate stacks for different purposes.

## Available Stacks

### 📄 HTML Resume Generator

A complete resume generation system that converts HTML templates to PDF using Chrome headless.

**Location:** [`html resume generator/`](./html%20resume%20generator/)

**Features:**

- Multiple resume templates (main and traditional)
- PDF generation from HTML
- Automated build scripts
- Clean, professional output

**Quick Start:**

```bash
cd "html resume generator"
./generate-resume.sh
```

[📖 Full Documentation](./html%20resume%20generator/README.md)

---

## Repository Structure

```
job-hunt/
├── README.md                    # This file
└── html resume generator/       # Resume generation stack
    ├── README.md               # Detailed documentation
    ├── resume.html             # Main resume template
    ├── resume-traditional.html # Traditional resume template
    ├── generate-resume.sh      # Generation script
    └── ...                     # Other stack files
```

## Contributing

Each stack is self-contained with its own documentation. Refer to the individual README files in each stack folder for specific setup and usage instructions.

## Future Stacks

This repository is designed to accommodate additional job hunting tools such as:

- Cover letter generators
- Application tracking systems
- Interview preparation tools
- Networking contact management
- And more...
