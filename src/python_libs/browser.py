from selenium import webdriver
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from robot.libraries.BuiltIn import BuiltIn

def open_chrome(url):
    options = Options()
    options.binary_location = "/usr/bin/google-chrome"
#    options.add_argument("--no-sandbox")
#    options.add_argument("--disable-dev-shm-usage")
#    options.add_argument("--headless")
    options.add_argument("--start-maximized")

    driver = webdriver.Chrome(
        service=Service(ChromeDriverManager().install()),
        options=options
    )

    seleniumlib = BuiltIn().get_library_instance("SeleniumLibrary")
    seleniumlib.register_driver(driver, alias="chrome")

    driver.get(url)

    return driver

def close_chrome():
    seleniumlib = BuiltIn().get_library_instance("SeleniumLibrary")
    seleniumlib.close_all_browsers()