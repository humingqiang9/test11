"""
A Python script to scrape page titles from a list of URLs using BeautifulSoup.
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def get_page_title(url):
    """Fetches the title of a webpage."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "No Title Found"
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None

def generate_random_filename():
    """Generates a random filename with a .txt extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"scraped_titles_{random_string}.txt"

def main():
    # Example list of URLs
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        # Add more URLs as needed
    ]

    titles = {}
    for url in urls:
        title = get_page_title(url)
        if title:
            titles[url] = title
            print(f"Scraped: {title} from {url}")

    # Save results to a randomly named file
    output_file = generate_random_filename()
    with open(output_file, 'w', encoding='utf-8') as f:
        for url, title in titles.items():
            f.write(f"{url}: {title}\n")

    print(f"Titles scraped and saved to {output_file}")

if __name__ == "__main__":
    main()
