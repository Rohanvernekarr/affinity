from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.common.by import By
import pandas as pd
from tabulate import tabulate
import time

#we use selenium because to scrape the data from olx website

def scrape_olx():
    url = "https://olx.in/items/q-car-cover?isSearchCall=true"

    driver = webdriver.Chrome(service=Service(ChromeDriverManager().install()))
    driver.get(url)

    # Wait for listings to load
    time.sleep(5)

    # Extract titles, descriptions, and prices
    titles = driver.find_elements(By.CSS_SELECTOR, "div._2tW1I span._2tW1I")
    descriptions = driver.find_elements(By.CSS_SELECTOR, "div._2tW1I div._2tW1I")
    prices = driver.find_elements(By.CSS_SELECTOR, "span._1zGtF")

    results = []
    for i in range(len(titles)):
        t = titles[i].text if i < len(titles) else ""
        d = descriptions[i].text if i < len(descriptions) else ""
        p = prices[i].text if i < len(prices) else ""
        results.append([t, d, p])

    driver.quit()

    df = pd.DataFrame(results, columns=["Title", "Description", "Price"])
    print(tabulate(df, headers="keys", tablefmt="psql"))

if __name__ == "__main__":
    scrape_olx()
