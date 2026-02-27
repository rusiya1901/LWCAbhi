import { LightningElement, track } from 'lwc';

export default class HelloWorld extends LightningElement {
    @track name = '';
    @track greeting = 'World';

    handleNameChange(event) {
        this.name = event.target.value;
    }

    handleClick() {
        this.greeting = this.name || 'World';
    }
}
