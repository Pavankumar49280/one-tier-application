import os
from pathlib import Path

repository = os.environ["ECR_REPOSITORY_URL"]
version = os.environ["IMAGE_VERSION"]

image = f"{repository}:{version}"

manifest_path = Path(__file__).parent /"deployment.yml"
rendered_path = Path(__file__).parent /"deployment_rendered.yml"

content = manifest_path.read_text()
content = content.replace("REPLACE_WITH_ECR_IMAGE", image)

rendered_path.write_text(content)