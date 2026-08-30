import { LightningElement } from 'lwc';

export default class MovieSearch extends LightningElement {
    selectedvalue='';

    get typeoptions(){
        return[
            {label:"None", value:""},
            {label:"Movie", value:"movie"},
            {label:"Series", value:"series"},
            {label:"Episode", value:"episode"}
        ];

    }

    handleChange(event){
        let {name, value} = event.target;
        if(name === "type"){
        this.selectedvalue = value;
        }
    }
}