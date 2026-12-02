from pathlib import Path
import re

def load_table(filename):
    source=(Path(__file__).parent/'lab1'/filename).read_text(encoding='utf-8')
    matches=re.findall(r"10'b\s*([01_]+)\s*:\s*[QY]\s*=\s*(?:10|3)'b\s*([01_]+)",source)
    return {int(a.replace('_',''),2):int(b.replace('_',''),2) for a,b in matches}

def check(all_inputs=False):
    states=load_table('Reg1L.v')
    outputs=load_table('rsp.v')
    expected=[4,4,4,2,2,2,1,1,1,2]
    assert len(states)==10 and len(outputs)==10
    for step,y in enumerate(expected):
        value=1<<((step+1)%10)
        q=states.get(value,0)
        actual=outputs.get(q,0)
        assert actual==y,(step,value,actual,y)
    if all_inputs:
        for value in range(1024):
            actual=outputs.get(states.get(value,0),0)
            expected_y=0
            for step,y in enumerate(expected):
                if value==1<<((step+1)%10): expected_y=y
            assert actual==expected_y,(value,actual,expected_y)
        print('PASS: all 1024 switch combinations')
    print('PASS: 10 variant-20 states from actual Verilog tables')

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument("--all-inputs",action="store_true")
    args=parser.parse_args()
    check(args.all_inputs)
