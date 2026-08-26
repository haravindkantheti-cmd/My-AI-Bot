import importlib.util
import os
import pathlib
import unittest


class AppPathTests(unittest.TestCase):
    def test_templates_directory_is_absolute_and_exists(self):
        project_dir = pathlib.Path(__file__).resolve().parent
        original_cwd = pathlib.Path.cwd()

        try:
            os.chdir(project_dir.parent)
            spec = importlib.util.spec_from_file_location(
                "assistant_app_main",
                project_dir / "main.py",
            )
            module = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(module)

            template_dir = pathlib.Path(module.templates.directory)
            self.assertTrue(template_dir.is_absolute())
            self.assertTrue(template_dir.exists())
            self.assertTrue((template_dir / "index.html").exists())
        finally:
            os.chdir(original_cwd)


if __name__ == "__main__":
    unittest.main()
