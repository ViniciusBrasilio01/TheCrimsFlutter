import os
import re

def update_font_sizes(directory):
    pattern = re.compile(r'fontSize:\s*(\d+(\.\d+)?)')
    
    for root, dirs, files in os.walk(directory):
        for file in files:
            if file.endswith('.dart'):
                path = os.path.join(root, file)
                with open(path, 'r', encoding='utf-8') as f:
                    content = f.read()
                
                def replace_func(match):
                    value = float(match.group(1))
                    new_value = value + 2
                    # If it was an int, keep it clean
                    if new_value == int(new_value):
                        return f'fontSize: {int(new_value)}'
                    else:
                        return f'fontSize: {new_value}'
                
                new_content = pattern.sub(replace_func, content)
                
                if new_content != content:
                    with open(path, 'w', encoding='utf-8') as f:
                        f.write(new_content)
                    print(f"Updated {path}")

if __name__ == "__main__":
    update_font_sizes('d:\\Projetos\\Mobile\\Flutter\\the_crims\\lib')
